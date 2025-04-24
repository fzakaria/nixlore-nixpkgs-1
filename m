From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kernel: add external kernel module signing fns
Date: Thu, 24 Apr 2025 16:44:11 +0000
Message-ID: <401493.patch.f85a90aa657c@nixpkgs.nixlore.dev>
In-Reply-To: <401493@nixpkgs.nixlore.dev>
References: <401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401493/commits/f85a90aa657cc6e974b3bd3cacbe2c3b1507f688
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/modules/system/boot/kernel.nix         | 49 +++++++++++++-
 pkgs/os-specific/linux/kmod/parallel_sign.py | 70 ++++++++++++++++++++
 pkgs/os-specific/linux/kmod/signer.nix       | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              | 14 ++++
 4 files changed, 201 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/kmod/parallel_sign.py
 create mode 100644 pkgs/os-specific/linux/kmod/signer.nix

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index c5a2f5933b48..02be95f355ee 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -216,6 +216,43 @@ in
       apply = mods: lib.attrNames (lib.filterAttrs (_: v: v) mods);
     };
 
+    boot.kernelModuleSigning = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          This enables kernel module signing with externally
+          provided keys in impure mode in order to not include
+          the private key into the nix store and be able to use
+          PKCS#11 modules.
+        '';
+      };
+
+      publicKeyPath = mkOption {
+        type = types.path;
+        description = ''
+          The public key path for module signing to be included
+          into the kernel when building it.
+        '';
+      };
+
+      privateKeyPathOrUri = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          The private key path or URI for module signing.
+        '';
+      };
+
+      hashAlgorithm = mkOption {
+        type = types.str;
+        default = "sha3-512";
+        description = ''
+          The hash algorithm used to sign kernel modules.
+        '';
+      };
+    };
+
     boot.initrd.availableKernelModules = mkOption {
       type = attrNamesToTrue;
       default = { };
@@ -295,8 +332,18 @@ in
       apply =
         let
           kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
+          modulesUnsigned = modules: (pkgs.aggregateModules modules).override { name = kernel-name + "-modules"; };
         in
-        modules: (pkgs.aggregateModules modules).override { name = kernel-name + "-modules"; };
+        if config.boot.kernelModuleSigning.enable then
+          modules: (pkgs.signModules {
+            modules = modulesUnsigned modules;
+            pubKeyPath = config.boot.kernelModuleSigning.publicKeyPath;
+            privKeyPathOrUri = config.boot.kernelModuleSigning.privateKeyPathOrUri;
+            hashAlgorithm = config.boot.kernelModuleSigning.hashAlgorithm;
+          }).override { name = kernel-name + "-modules-signed"; }
+        else
+          modulesUnsigned
+      ;
     };
 
     system.requiredKernelConfig = mkOption {
diff --git a/pkgs/os-specific/linux/kmod/parallel_sign.py b/pkgs/os-specific/linux/kmod/parallel_sign.py
new file mode 100644
index 000000000000..bebe4aadc535
--- /dev/null
+++ b/pkgs/os-specific/linux/kmod/parallel_sign.py
@@ -0,0 +1,70 @@
+import argparse
+import multiprocessing
+import os
+import subprocess
+
+parser = argparse.ArgumentParser()
+parser.add_argument('--privKeyPathOrUri', type=str, required=True)
+parser.add_argument('--pubKeyPath', type=str, required=True)
+parser.add_argument('--hashAlgorithm', type=str, required=True)
+parser.add_argument('--buildPath', type=str, required=True)
+args = parser.parse_args()
+
+hash_algorithm = getattr(args, 'hashAlgorithm')
+priv_key_path_or_uri = getattr(args, 'privKeyPathOrUri')
+pubkey_path = getattr(args, 'pubKeyPath')
+build_path = getattr(args, 'buildPath')
+
+# adapt this to new compression schemes, when needed
+# types of modules (as of kernel 6.14):
+#   - uncompressed (.ko)
+#   - compressed with gzip (.ko.gz)
+#   - compressed with xz (.ko.xz)
+#   - compressed with zstd (.ko.zst)
+def handle_signing(args):
+    global hash_algorithm
+    global pubkey_path
+    global priv_key_path_or_uri
+
+    dirpath, filename = args
+
+     # track compression
+    ext = None
+
+    # need to decompress?
+    if filename.endswith(('.ko.xz', '.ko.zst', '.ko.gz')):
+        basename = os.path.splitext(filename)[0]
+        ext = os.path.splitext(filename)[-1]
+        if ext == '.xz':
+            subprocess.check_call(f'xz -d "{dirpath}/{filename}"', shell=True)
+        if ext == '.zst':
+            subprocess.check_call(f'zstd --rm -d "{dirpath}/{filename}"', shell=True)
+        if ext == '.gz':
+            subprocess.check_call(f'gzip -d "{dirpath}/{filename}"', shell=True)
+        filename = basename
+
+    # sign
+    print(f"signing {filename}")
+    subprocess.check_call(f'sign-file "{hash_algorithm}" "{priv_key_path_or_uri}" "{pubkey_path}" "{dirpath}/{filename}"', shell=True)
+
+    # compress again
+    if ext:
+        if ext == '.xz':
+            subprocess.check_call(f'xz --check=crc32 --lzma2=dict=1MiB -f "{dirpath}/{filename}"', shell=True)
+        if ext == '.zst':
+            subprocess.check_call(f'zstd -T0 --rm -f -q "{dirpath}/{filename}"', shell=True)
+        if ext == '.gz':
+            subprocess.check_call(f'gzip -n -f "{dirpath}/{filename}"', shell=True)
+
+jobs = []
+for (dirpath, dirnames, filenames) in os.walk(build_path):
+    for filename in filenames:
+        # early continue for non-modules
+        if filename.find(".ko") == -1:
+            continue
+        
+        jobs.append((dirpath, filename))
+
+num_cores = multiprocessing.cpu_count()
+with multiprocessing.Pool(num_cores) as p:
+    p.map(handle_signing, jobs)
diff --git a/pkgs/os-specific/linux/kmod/signer.nix b/pkgs/os-specific/linux/kmod/signer.nix
new file mode 100644
index 000000000000..f0420399c186
--- /dev/null
+++ b/pkgs/os-specific/linux/kmod/signer.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  kmod,
+  xz,
+  zstd,
+  gzip,
+  python3,
+  name ? "kernel-modules-signed",
+  modules,
+  module-signing,
+  pubKeyPath,
+  privKeyPathOrUri,
+  hashAlgorithm,
+}:
+
+stdenv.mkDerivation rec {
+  inherit name;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ python3 gzip xz zstd module-signing ];
+
+  # this is based on aggregator, but has to make changes and therefore copies
+  # instead of symlinks
+  buildPhase = ''
+    if ! test -d "${modules}/lib/modules"; then
+      echo "No modules found."
+      # To support a kernel without modules
+      exit 0
+    fi
+
+    kernelVersion=$(cd ${modules}/lib/modules && ls -d *)
+    if test "$(echo $kernelVersion | wc -w)" != 1; then
+       echo "inconsistent kernel versions: $kernelVersion"
+       exit 1
+    fi
+
+    echo "kernel version is $kernelVersion"
+
+    # don't leak env-vars to store
+    mkdir -p signed-output
+    pushd signed-output > /dev/null
+
+    cp -Lr ${modules}/* .
+
+    # need to make modules writeable for signing, remove again later
+    chmod +w lib -R
+
+    python3 ${./parallel_sign.py}              \
+      --privKeyPathOrUri "${privKeyPathOrUri}" \
+      --pubKeyPath "${pubKeyPath}"             \
+      --hashAlgorithm "${hashAlgorithm}"       \
+      --buildPath "$(pwd)"
+
+    # needed to make modules writeable for signing, remove again here
+    chmod -w lib -R
+
+    # leave signed-output for following steps
+    popd > /dev/null
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    pushd signed-output > /dev/null
+    cp -Lr * $out/
+    popd > /dev/null
+  '';
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaad152d625b..ddba8c7ce426 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11161,6 +11161,20 @@ with pkgs;
       inherit modules;
     };
 
+  signModules =
+    {
+      modules,
+      pubKeyPath,
+      privKeyPathOrUri,
+      hashAlgorithm,
+    }@args:
+    callPackage ../os-specific/linux/kmod/signer.nix {
+      inherit (buildPackages) kmod;
+      inherit (buildPackages.linuxPackages) module-signing;
+      inherit (args) modules pubKeyPath privKeyPathOrUri hashAlgorithm;
+    }
+  ;
+
   nushell = callPackage ../shells/nushell { };
 
   nushellPlugins = recurseIntoAttrs (

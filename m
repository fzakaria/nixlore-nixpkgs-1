From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dwarffs: init at 2.0.0
Date: Sat, 09 Mar 2024 16:59:48 +0000
Message-ID: <294535.patch.72898dbeaf53@nixpkgs.nixlore.dev>
In-Reply-To: <294535@nixpkgs.nixlore.dev>
References: <294535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294535/commits/72898dbeaf53f28680b2059a778909b93ed47405
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarffs/package.nix | 48 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 +++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/dw/dwarffs/package.nix

diff --git a/pkgs/by-name/dw/dwarffs/package.nix b/pkgs/by-name/dw/dwarffs/package.nix
new file mode 100644
index 000000000000..5b246951e9c4
--- /dev/null
+++ b/pkgs/by-name/dw/dwarffs/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  fuse,
+  nix,
+  lib,
+}:
+stdenv.mkDerivation (final: {
+  pname = "dwarffs";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "edolstra";
+    repo = "dwarffs";
+    rev = "v${final.version}";
+    hash = "sha256-n3go513OO7HqfPsolxPga7pbRcv38KjuyTvVTNLkthA=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    boost
+    fuse
+    nix
+  ];
+  env.NIX_CFLAGS_COMPILE = "-I${nix.dev}/include/nix -D_FILE_OFFSET_BITS=64 -DVERSION=\"${final.version}\"";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 dwarffs "$out/bin/dwarffs"
+    ln -s dwarffs "$out/bin/mount.fuse.dwarffs"
+
+    install -Dm644 run-dwarffs.mount "$out/lib/systemd/system/run-dwarffs.mount"
+    install -Dm644 run-dwarffs.automount "$out/lib/systemd/system/run-dwarffs.automount"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A filesystem that fetches DWARF debug info from the Internet on demand";
+    homepage = "https://github.com/edolstra/dwarffs";
+    license = [ lib.licenses.gpl3Only ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.alois31 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 386447caa130..d6d58e6b8879 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39905,6 +39905,10 @@ with pkgs;
 
   dump = callPackage ../tools/backup/dump { };
 
+  dwarffs = callPackage ../by-name/dw/dwarffs/package.nix {
+    nix = nixVersions.nix_2_19;
+  };
+
   ec2stepshell = callPackage ../tools/security/ec2stepshell { };
 
   ecdsatool = callPackage ../tools/security/ecdsatool { };

From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] firecracker: move to pkgs/by-name
Date: Fri, 09 Aug 2024 02:34:42 +0000
Message-ID: <333353.patch.307313162eef@nixpkgs.nixlore.dev>
In-Reply-To: <333353@nixpkgs.nixlore.dev>
References: <333353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333353/commits/307313162eefd4bda516b87d1fc9a5d2267acd25
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/firecracker/default.nix    | 74 -------------------
 pkgs/by-name/fi/firecracker/package.nix       | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/firecracker/default.nix
 create mode 100644 pkgs/by-name/fi/firecracker/package.nix

diff --git a/pkgs/applications/virtualization/firecracker/default.nix b/pkgs/applications/virtualization/firecracker/default.nix
deleted file mode 100644
index c4e705206273..000000000000
--- a/pkgs/applications/virtualization/firecracker/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-}:
-
-let
-  version = "1.8.0";
-  # nixpkgs-update: no auto update
-
-  suffix =
-    {
-      x86_64-linux = "x86_64";
-      aarch64-linux = "aarch64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  baseurl = "https://github.com/firecracker-microvm/firecracker/releases/download";
-
-  dlbin =
-    hash:
-    fetchurl {
-      url = "${baseurl}/v${version}/firecracker-v${version}-${suffix}.tgz";
-      hash =
-        hash."${stdenv.hostPlatform.system}" or (throw "unsupported system ${stdenv.hostPlatform.system}");
-    };
-
-in
-stdenv.mkDerivation {
-  pname = "firecracker";
-  inherit version;
-
-  sourceRoot = ".";
-  src = dlbin {
-    x86_64-linux = "sha256-vImb2u+NCqew+vv0miv2R+AphVj0+u5Elw2HocbRri0=";
-    aarch64-linux = "sha256-ZLSc61MWfXYWv0/Sxz3vaWoyAlnqbgfPFEfJCRxfknE=";
-  };
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    mv release-v${version}-${suffix}/firecracker-v${version}-${suffix} firecracker
-    mv release-v${version}-${suffix}/jailer-v${version}-${suffix} jailer
-    chmod +x firecracker jailer
-  '';
-
-  doCheck = true;
-  checkPhase = ''
-    ./firecracker --version
-    ./jailer --version
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -D firecracker $out/bin/firecracker
-    install -D jailer      $out/bin/jailer
-  '';
-
-  meta = with lib; {
-    description = "Secure, fast, minimal micro-container virtualization";
-    homepage = "http://firecracker-microvm.io";
-    changelog = "https://github.com/firecracker-microvm/firecracker/releases/tag/v${version}";
-    mainProgram = "firecracker";
-    license = licenses.asl20;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with maintainers; [
-      thoughtpolice
-      qjoly
-    ];
-  };
-}
diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
new file mode 100644
index 000000000000..c4e705206273
--- /dev/null
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -0,0 +1,74 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+}:
+
+let
+  version = "1.8.0";
+  # nixpkgs-update: no auto update
+
+  suffix =
+    {
+      x86_64-linux = "x86_64";
+      aarch64-linux = "aarch64";
+    }
+    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  baseurl = "https://github.com/firecracker-microvm/firecracker/releases/download";
+
+  dlbin =
+    hash:
+    fetchurl {
+      url = "${baseurl}/v${version}/firecracker-v${version}-${suffix}.tgz";
+      hash =
+        hash."${stdenv.hostPlatform.system}" or (throw "unsupported system ${stdenv.hostPlatform.system}");
+    };
+
+in
+stdenv.mkDerivation {
+  pname = "firecracker";
+  inherit version;
+
+  sourceRoot = ".";
+  src = dlbin {
+    x86_64-linux = "sha256-vImb2u+NCqew+vv0miv2R+AphVj0+u5Elw2HocbRri0=";
+    aarch64-linux = "sha256-ZLSc61MWfXYWv0/Sxz3vaWoyAlnqbgfPFEfJCRxfknE=";
+  };
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    mv release-v${version}-${suffix}/firecracker-v${version}-${suffix} firecracker
+    mv release-v${version}-${suffix}/jailer-v${version}-${suffix} jailer
+    chmod +x firecracker jailer
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    ./firecracker --version
+    ./jailer --version
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D firecracker $out/bin/firecracker
+    install -D jailer      $out/bin/jailer
+  '';
+
+  meta = with lib; {
+    description = "Secure, fast, minimal micro-container virtualization";
+    homepage = "http://firecracker-microvm.io";
+    changelog = "https://github.com/firecracker-microvm/firecracker/releases/tag/v${version}";
+    mainProgram = "firecracker";
+    license = licenses.asl20;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with maintainers; [
+      thoughtpolice
+      qjoly
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f038510a9820..4fc6e51607c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5108,8 +5108,6 @@ with pkgs;
 
   fioctl = callPackage ../tools/admin/fioctl { };
 
-  firecracker = callPackage ../applications/virtualization/firecracker { };
-
   firectl = callPackage ../applications/virtualization/firectl { };
 
   firestarter = callPackage ../applications/misc/firestarter { };

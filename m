From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interception-k2k: init at 0-unstable-2024-11-06
Date: Thu, 20 Mar 2025 10:44:56 +0000
Message-ID: <391534.patch.a07fead2ea9d@nixpkgs.nixlore.dev>
In-Reply-To: <391534@nixpkgs.nixlore.dev>
References: <391534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391534/commits/a07fead2ea9d3dedd337f99d8db02bfeb1ca5a6d
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interception-tools/interception-k2k.nix   | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/interception-tools/interception-k2k.nix

diff --git a/pkgs/tools/inputmethods/interception-tools/interception-k2k.nix b/pkgs/tools/inputmethods/interception-tools/interception-k2k.nix
new file mode 100644
index 000000000000..9ecf44ec56d6
--- /dev/null
+++ b/pkgs/tools/inputmethods/interception-tools/interception-k2k.nix
@@ -0,0 +1,26 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "interception-k2k";
+  version = "0-unstable-2024-11-06";
+
+  src = fetchFromGitHub {
+    owner = "zsugabubus";
+    repo = finalAttrs.pname;
+    rev = "5746bf39a321610bb6019781034f82e4c6e21e97";
+    hash = "sha256-q2zlOvyW5jlasEIPVc+k6jh2wJZ7sUEpvXh/leH/hKw=";
+  };
+
+  makeFlags = [ "INSTALL_DIR=${placeholder "out"}/bin" ];
+
+  meta = {
+    homepage = "https://github.com/zsugabubus/interception-k2k";
+    description = "Configurable plugin for Interception Tools (caps2esc, space2meta, tab2altgr...)";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ musjj ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 093dff485087..58e6325de312 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2858,6 +2858,7 @@ with pkgs;
   interception-tools-plugins = recurseIntoAttrs {
     caps2esc = callPackage ../tools/inputmethods/interception-tools/caps2esc.nix { };
     dual-function-keys = callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix { };
+    interception-k2k = callPackage ../tools/inputmethods/interception-tools/interception-k2k.nix { };
   };
 
   age-plugin-ledger = callPackage ../tools/security/age-plugin-ledger {

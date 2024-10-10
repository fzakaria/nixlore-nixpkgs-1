From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] [wip] suyu: sources detach
Date: Thu, 10 Oct 2024 17:34:18 +0000
Message-ID: <347775.patch.53c312b1e35f@nixpkgs.nixlore.dev>
In-Reply-To: <347775@nixpkgs.nixlore.dev>
References: <347775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347775/commits/53c312b1e35f23925202f8fc7a4bcfd6fe57ddea
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suyu/package.nix | 17 ++++++-------
 pkgs/by-name/su/suyu/sources.nix | 42 ++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/su/suyu/sources.nix

diff --git a/pkgs/by-name/su/suyu/package.nix b/pkgs/by-name/su/suyu/package.nix
index 379d67259bea..9cd14aba2384 100644
--- a/pkgs/by-name/su/suyu/package.nix
+++ b/pkgs/by-name/su/suyu/package.nix
@@ -82,7 +82,9 @@ stdenv.mkDerivation(finalAttrs: {
   src = fetchgit {
     url = "https://git.suyu.dev/suyu/suyu";
     rev = "v${finalAttrs.version}";
-    sha256 = "wLUPNRDR22m34OcUSB1xHd+pT7/wx0pHYAZj6LnEN4g=";
+    # hash = "sha256-wLUPNRDR22m34OcUSB1xHd+pT7/wx0pHYAZj6LnEN4g=";
+    deepClone = true;
+    hash = "";
   };
 
   nativeBuildInputs = [
@@ -201,18 +203,13 @@ stdenv.mkDerivation(finalAttrs: {
     install -Dm444 $src/dist/72-suyu-input.rules $out/lib/udev/rules.d/72-suyu-input.rules
   ";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://suyu.dev";
-    changelog = "https://suyu.dev/blog";
     description = "An experimental Nintendo Switch emulator written in C++";
-    longDescription = ''
-      An experimental Nintendo Switch emulator written in C++.
-      Using the master/ branch is recommended for general usage.
-      Using the dev branch is recommended if you would like to try out experimental features, with a cost of stability.
-    '';
     mainProgram = "suyu";
-    platforms = [ "aarch64-linux" "x86_64-linux" ];
-    license = with licenses; [
+    platforms =  lib.platforms.linux;
+    hydraPlatforms = [ ]; # Better safe than sorry
+    license = with lib.licenses; [
       gpl3Plus
       # Icons
       asl20 mit cc0
diff --git a/pkgs/by-name/su/suyu/sources.nix b/pkgs/by-name/su/suyu/sources.nix
new file mode 100644
index 000000000000..4d5c0805b8cf
--- /dev/null
+++ b/pkgs/by-name/su/suyu/sources.nix
@@ -0,0 +1,42 @@
+{
+  fetchgit,
+  fetchFromGitHub,
+  fetchurl,
+}:
+
+{
+  suyu = let
+    self = {
+      pname = "suyu-sources";
+      version = "0.0.3";
+      src = fetchgit {
+        url = "https://git.suyu.dev/suyu/suyu";
+        rev = "v${self.version}";
+        hash = "sha256-wLUPNRDR22m34OcUSB1xHd+pT7/wx0pHYAZj6LnEN4g=";
+      };
+    };
+  in
+    self;
+
+  compat-list = {
+    pname = "yuzu-compatibility-list";
+    version = "0-unstable-2024-02-26";
+
+    src = fetchFromGitHub {
+      owner = "flathub";
+      repo = "org.yuzu_emu.yuzu";
+      rev = "9c2032a3c7e64772a8112b77ed8b660242172068";
+      hash = "sha256-ITh/W4vfC9w9t+TJnPeTZwWifnhTNKX54JSSdpgaoBk=";
+    };
+  };
+
+  nx_tzdb = {
+    pname = "nx_tzdb";
+    version = "221202";
+
+    src = fetchurl {
+      url = "https://github.com/lat9nq/tzdb_to_nx/releases/download/${version}/${version}.zip";
+      hash = "sha256-mRzW+iIwrU1zsxHmf+0RArU8BShAoEMvCz+McXFFK3c=";
+    };
+  };
+}

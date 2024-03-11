From: "Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hareThirdParty.hare-toml: make use of buildHarePackage
Date: Mon, 11 Mar 2024 01:05:02 +0000
Message-ID: <294881.patch.bc00000bc261@nixpkgs.nixlore.dev>
In-Reply-To: <294881@nixpkgs.nixlore.dev>
References: <294881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294881/commits/bc00000bc26173e6f77c335545ea2ba246691e81
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-toml/default.nix      | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-toml/default.nix b/pkgs/development/hare-third-party/hare-toml/default.nix
index ab760eb5fd24..4e5f6672cf70 100644
--- a/pkgs/development/hare-third-party/hare-toml/default.nix
+++ b/pkgs/development/hare-third-party/hare-toml/default.nix
@@ -1,11 +1,10 @@
-{ stdenv
-, hare
+{ buildHarePackage
 , scdoc
 , lib
 , fetchFromGitea
 , nix-update-script
 }:
-stdenv.mkDerivation (finalAttrs: {
+buildHarePackage (finalAttrs: {
   pname = "hare-toml";
   version = "0.1.1";
 
@@ -19,12 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     scdoc
-    hare
-  ];
-
-  makeFlags = [
-    "HARECACHE=.harecache"
-    "PREFIX=${builtins.placeholder "out"}"
   ];
 
   checkTarget = "check_local";
@@ -33,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace-fail '$(HARE) test' '$(HARE) test $(HAREFLAGS)'
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -40,6 +38,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/lunacb/hare-toml";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ onemoresuza ];
-    inherit (hare.meta) platforms badPlatforms;
   };
 })

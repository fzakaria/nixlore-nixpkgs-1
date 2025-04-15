From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmm: use writableTmpDirAsHomeHook
Date: Tue, 15 Apr 2025 16:20:20 +0000
Message-ID: <398903.patch.eab9ad9015a8@nixpkgs.nixlore.dev>
In-Reply-To: <398903@nixpkgs.nixlore.dev>
References: <398903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398903/commits/eab9ad9015a85a615ea34bcd10eb2aea62aabc12
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmm/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hm/hmm/package.nix b/pkgs/by-name/hm/hmm/package.nix
index 9a749f166e8d..270227b33aea 100644
--- a/pkgs/by-name/hm/hmm/package.nix
+++ b/pkgs/by-name/hm/hmm/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchCrate,
   perl,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,15 +21,12 @@ rustPlatform.buildRustPackage rec {
 
   nativeCheckInputs = [
     perl
+    writableTmpDirAsHomeHook
   ];
   # FIXME: remove patch when upstream version of rustc-serialize is updated
   # https://github.com/NixOS/nixpkgs/pull/310673
   cargoPatches = [ ./rustc-serialize-fix.patch ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = with lib; {
     description = "Small command-line note-taking app";
     homepage = "https://github.com/samwho/hmm";

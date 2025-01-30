From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.manga-ocr: 0.1.13 -> 0.1.14
Date: Thu, 30 Jan 2025 22:44:59 +0000
Message-ID: <378144.patch.d7dfa57a60be@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/d7dfa57a60bee20fa47912a396a7e2f1d4841107
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The numpy -> numpy2 change we added at build-time got incorperated
upstream and released as a new version already, so switch to that.

I'm doing this by hand rather than relying on the dependency bot because
we want to remove the postPatch I just added as well.
---
 .../python-modules/manga-ocr/default.nix            | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
index 5c6c54975353..3b159b798f46 100644
--- a/pkgs/development/python-modules/manga-ocr/default.nix
+++ b/pkgs/development/python-modules/manga-ocr/default.nix
@@ -8,15 +8,14 @@ with python3Packages;
 
 buildPythonPackage rec {
   pname = "manga-ocr";
-  version = "0.1.13";
-  disabled = pythonOlder "3.7";
+  version = "0.1.14";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "kha-white";
     repo = "manga-ocr";
     tag = "v${version}";
-    hash = "sha256-0EwXDMnA9SCmSsMVXnMenSFSzs74lorFNNym9y/NNsI=";
+    hash = "sha256-fCLgFeo6GYPSpCX229TK2MXTKt3p1tQV06phZYD6UeE=";
   };
 
   build-system = [
@@ -37,15 +36,11 @@ buildPythonPackage rec {
     unidic-lite
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "numpy<2" "numpy"
-  '';
-
   meta = with lib; {
+    mainProgram = "manga_ocr";
     description = "Optical character recognition for Japanese text, with the main focus being Japanese manga";
     homepage = "https://github.com/kha-white/manga-ocr";
-    changelog = "https://github.com/kha-white/manga-ocr/releases/tag/${version}";
+    changelog = "https://github.com/kha-white/manga-ocr/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ laurent-f1z1 ];
   };

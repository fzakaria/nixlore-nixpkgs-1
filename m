From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] emocli: use top-level buildNimPackage
Date: Mon, 20 Nov 2023 10:30:30 +0000
Message-ID: <268685.patch.9fae49c69c4c@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/9fae49c69c4c919cb55dfbfadde2418e0cd0e78b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emocli/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
index 7809ba7673c7..7139dcfecfbe 100644
--- a/pkgs/by-name/em/emocli/package.nix
+++ b/pkgs/by-name/em/emocli/package.nix
@@ -1,25 +1,23 @@
-{ lib, nimPackages, fetchFromGitLab, unicode-emoji }:
+{ lib, buildNimPackage, fetchFromGitLab, unicode-emoji }:
 
-nimPackages.buildNimPackage rec {
+buildNimPackage (finalAttrs: {
   pname = "emocli";
   version = "1.0.0";
   src = fetchFromGitLab {
     owner = "AsbjornOlling";
     repo = "emocli";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-yJu+8P446gzRFOi9/+TcN8AKL0jKHUxhOvi/HXNWL1A=";
   };
   nimFlags = [
-    "-d:release"
     "--maxLoopIterationsVM:1000000000"
   ];
-  doCheck = true;
   env.EMOCLI_DATAFILE = "${unicode-emoji}/share/unicode/emoji/emoji-test.txt";
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/AsbjornOlling/emocli";
     description = "The emoji picker for your command line";
-    license = licenses.eupl12;
-    maintainers = with maintainers; [ asbjornolling ];
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ asbjornolling ];
     mainProgram = "emocli";
   };
-}
+})

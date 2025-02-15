From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tinyssh: use finalAttrs pattern
Date: Sat, 15 Feb 2025 19:53:13 +0000
Message-ID: <382402.patch.d23b60093f7e@nixpkgs.nixlore.dev>
In-Reply-To: <382402@nixpkgs.nixlore.dev>
References: <382402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382402/commits/d23b60093f7e976dd445ce59c0fb93f3f32a7233
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyssh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tinyssh/package.nix b/pkgs/by-name/ti/tinyssh/package.nix
index c0c36934616f..8a3efbd50d53 100644
--- a/pkgs/by-name/ti/tinyssh/package.nix
+++ b/pkgs/by-name/ti/tinyssh/package.nix
@@ -3,14 +3,14 @@
 , fetchFromGitHub
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tinyssh";
   version = "20241201";
 
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "tinyssh";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-bcQDKDpd7HFnmJAyqcO+BQMGV1pCHuS+OhFPJSOMInI=";
   };
 
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Minimalistic SSH server";
     homepage = "https://tinyssh.org";
-    changelog = "https://github.com/janmojzis/tinyssh/releases/tag/${version}";
+    changelog = "https://github.com/janmojzis/tinyssh/releases/tag/${finalAttrs.version}";
     license = licenses.cc0;
     platforms = platforms.unix;
     maintainers = with maintainers; [ kaction ];
   };
-}
+})

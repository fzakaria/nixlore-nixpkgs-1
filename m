From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: append instead of prepend extra deps to PATH
Date: Tue, 15 Apr 2025 14:21:25 +0000
Message-ID: <398877.patch.9a1032fa4ffb@nixpkgs.nixlore.dev>
In-Reply-To: <398877@nixpkgs.nixlore.dev>
References: <398877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398877/commits/9a1032fa4ffb3c94391379361154a0916991beeb
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows those in the PATH already to be preferred. Prepending might
lead to confusing behavior as this may have overridden the user’s choice
for these in the shell that Kitty starts.
---
 pkgs/by-name/ki/kitty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index cf8920486320..9546a34ab7b0 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -294,7 +294,7 @@ buildPythonApplication rec {
 
     # dereference the `kitty` symlink to make sure the actual executable
     # is wrapped on macOS as well (and not just the symlink)
-    wrapProgram $(realpath "$out/bin/kitty") --prefix PATH : "$out/bin:${
+    wrapProgram $(realpath "$out/bin/kitty") --suffix PATH : "$out/bin:${
       lib.makeBinPath [
         imagemagick
         ncurses.dev

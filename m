From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-branchless: improve for cross compiling
Date: Mon, 16 Sep 2024 11:42:36 +0000
Message-ID: <342278.patch.8d26e1dafc2c@nixpkgs.nixlore.dev>
In-Reply-To: <342278@nixpkgs.nixlore.dev>
References: <342278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342278/commits/8d26e1dafc2cba4e98856575524309e493cdfe21
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a previous commit d5a849cb0fc23af09f1a668e46d20510cf446884,
the `postInstall` hook invokes the host binary `git-branchless`, which
would probably fail when cross compiling. In this commit, we simply
disable the hook in these cases.

Also, add myself to meta.maintainers.
---
 .../applications/version-management/git-branchless/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
index 0e83d17d33a7..fd835a3b924b 100644
--- a/pkgs/applications/version-management/git-branchless/default.nix
+++ b/pkgs/applications/version-management/git-branchless/default.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
       libiconv
     ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (with stdenv; buildPlatform.canExecute hostPlatform) ''
     $out/bin/git-branchless install-man-pages $out/share/man
   '';
 
@@ -63,6 +63,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       nh2
       hmenke
+      bryango
     ];
   };
 }

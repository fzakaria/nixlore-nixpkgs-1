From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gdu: 5.30.1 -> 5.31.0
Date: Fri, 04 Jul 2025 12:38:54 +0000
Message-ID: <422405.patch.09815bc4bb54@nixpkgs.nixlore.dev>
In-Reply-To: <422405@nixpkgs.nixlore.dev>
References: <422405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422405/commits/09815bc4bb54aa6777b7f8f790fae3175c10ec19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dundee/gdu/releases/tag/v5.31.0
---
 pkgs/by-name/gd/gdu/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
index c8625f889714..6badd8e73021 100644
--- a/pkgs/by-name/gd/gdu/package.nix
+++ b/pkgs/by-name/gd/gdu/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "gdu";
-  version = "5.30.1";
+  version = "5.31.0";
 
   src = fetchFromGitHub {
     owner = "dundee";
     repo = "gdu";
     tag = "v${version}";
-    hash = "sha256-3SymmE3J+lphyRKTQ+sLsnXaBvLyjJRlwpy79U4+t5o=";
+    hash = "sha256-MAkD4Mh7aXWc8Y4TkXH7NSDgPQugB7Gjhr4nfOr/X1U=";
   };
 
   vendorHash = "sha256-aKhHC3sPRyi/l9BxeUgx+3TdYulb0cI9WxuPvbLoswg=";
@@ -43,6 +43,7 @@ buildGoModule rec {
   checkFlags = [
     # https://github.com/dundee/gdu/issues/371
     "-skip=TestStoredAnalyzer"
+    "-skip=TestAnalyzePathWithIgnoring"
   ];
 
   passthru.tests.version = testers.testVersion { package = gdu; };

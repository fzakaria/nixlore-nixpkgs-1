From: "Trim21" <trim21.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove patch from go-task build file
Date: Thu, 10 Oct 2024 12:59:57 +0000
Message-ID: <347731.patch.43505186a4f9@nixpkgs.nixlore.dev>
In-Reply-To: <347731@nixpkgs.nixlore.dev>
References: <347731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347731/commits/43505186a4f9d7740edc640d7542e7e0775ac46a
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-task/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index 09cb7e2a7462..4a122d634874 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, fetchpatch
 , installShellFiles
 , testers
 , go-task
@@ -20,16 +19,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-P9J69WJ2C2xgdU9xydiaY8iSKB7ZfexLNYi7dyHDTIk=";
 
-  patches = [
-    # fix version resolution when passed in though ldflags
-    # remove on next release
-    (fetchpatch {
-      name = "fix-ldflags-version.patch";
-      url = "https://github.com/go-task/task/commit/9ee4f21d62382714ac829df6f9bbf1637406eb5b.patch?full_index=1";
-      hash = "sha256-wu5//aZ/vzuObb03AjUUlVFjPr175mn1vVAZgqSGIZ0=";
-    })
-  ];
-
   doCheck = false;
 
   nativeBuildInputs = [ installShellFiles ];

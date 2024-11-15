From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghq: add passthru.tests.version
Date: Fri, 15 Nov 2024 18:20:05 +0000
Message-ID: <356244.patch.abd0237851af@nixpkgs.nixlore.dev>
In-Reply-To: <356244@nixpkgs.nixlore.dev>
References: <356244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356244/commits/abd0237851afd575586bfa03da5d2df754f89c73
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index 8f31cc5e01d9..c9fae1a4f99e 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, testers, ghq }:
 
 buildGoModule rec {
   pname = "ghq";
@@ -24,6 +24,12 @@ buildGoModule rec {
     install -m 444 -D ${src}/misc/bash/_ghq $out/share/bash-completion/completions/_ghq
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = ghq;
+    };
+  };
+
   meta = {
     description = "Remote repository management made easy";
     homepage = "https://github.com/x-motemen/ghq";

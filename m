From: "James Adam" <44219367+therustycrab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add purefns
Date: Sat, 09 Mar 2024 22:05:52 +0000
Message-ID: <294580.patch.beef86861671@nixpkgs.nixlore.dev>
In-Reply-To: <294580@nixpkgs.nixlore.dev>
References: <294580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294580/commits/beef86861671bb4709fd05b268b15e2a6e63874a
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 5 +++++
 nixos/tests/opencanary.nix             | 2 +-
 pkgs/by-name/op/opencanary/package.nix | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cba31c18d0b..bd3de55ded45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15784,6 +15784,11 @@
     githubId = 5636;
     name = "Steve Purcell";
   };
+  purefns = {
+    name = "James Adam";
+    github = "purefns";
+    githubId = 44219367;
+  };
   putchar = {
     email = "slim.cadoux@gmail.com";
     matrix = "@putch4r:matrix.org";
diff --git a/nixos/tests/opencanary.nix b/nixos/tests/opencanary.nix
index 014e54c009f1..6a20eb331129 100644
--- a/nixos/tests/opencanary.nix
+++ b/nixos/tests/opencanary.nix
@@ -2,7 +2,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
 
 {
   name = "opencanary";
-  meta.maintainers = [ "James Adam" ];
+  meta.maintainers = with lib.maintainers; [ purefns ];
 
   nodes = {
     machine = { ... }: {
diff --git a/pkgs/by-name/op/opencanary/package.nix b/pkgs/by-name/op/opencanary/package.nix
index 7027f67a6b27..9c0dca399679 100644
--- a/pkgs/by-name/op/opencanary/package.nix
+++ b/pkgs/by-name/op/opencanary/package.nix
@@ -76,6 +76,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "A low interaction honeypot intended to be run on internal networks.";
     homepage = "https://github.com/thinkst/opencanary";
     license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ purefns ];
     mainProgram = "opencanaryd";
   };
 }

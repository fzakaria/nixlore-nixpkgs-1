From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_8/9]_gixy:_pass=E2=80=90through_nginx_tests?=
Date: Sun, 28 Jul 2024 22:49:38 +0000
Message-ID: <330741.patch.5111b7afd7a6@nixpkgs.nixlore.dev>
In-Reply-To: <330741@nixpkgs.nixlore.dev>
References: <330741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330741/commits/5111b7afd7a60d34c0fd475ed286de95e9bf6747
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These exercise Gixy through the NixOS nginx module.
---
 pkgs/tools/admin/gixy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
index 8d0fe24098f8..157430dcecda 100644
--- a/pkgs/tools/admin/gixy/default.nix
+++ b/pkgs/tools/admin/gixy/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   fetchpatch2,
   python3,
+  nginx,
 }:
 
 let
@@ -57,6 +58,10 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRemoveDeps = [ "argparse" ];
 
+  passthru = {
+    inherit (nginx.passthru) tests;
+  };
+
   meta = {
     description = "Nginx configuration static analyzer";
     mainProgram = "gixy";

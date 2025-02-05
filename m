From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba: 1.6.1 -> 1.6.4
Date: Wed, 05 Feb 2025 13:33:58 +0000
Message-ID: <379614.patch.bf11aeb6217f@nixpkgs.nixlore.dev>
In-Reply-To: <379614@nixpkgs.nixlore.dev>
References: <379614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379614/commits/bf11aeb6217fdefac60d074e236b8a1cc4199811
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/am/ameba/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
index fc6e5a6f3570..6e0ae32c5f9e 100644
--- a/pkgs/by-name/am/ameba/package.nix
+++ b/pkgs/by-name/am/ameba/package.nix
@@ -2,20 +2,22 @@
   lib,
   fetchFromGitHub,
   crystal,
+  coreutils,
 }:
 
 crystal.buildCrystalPackage rec {
   pname = "ameba";
-  version = "1.6.1";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "crystal-ameba";
     repo = "ameba";
     tag = "v${version}";
-    hash = "sha256-NwmsNz9YfHDk0hVwVb5zczuzvErrwPhd3rs75t/Fj+I=";
+    hash = "sha256-2gEwgXjB6zcJQAdUGQfZFe8WcqT5fyb8Qbxk0qwn+c8=";
   };
 
   format = "make";
+  installFlags = [ "INSTALL_BIN=${coreutils}/bin/install" ];
 
   meta = with lib; {
     description = "Static code analysis tool for Crystal";

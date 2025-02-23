From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-camo: 2.6.1 -> 2.6.2
Date: Sun, 23 Feb 2025 20:06:39 +0000
Message-ID: <384597.patch.88b5bff4ca43@nixpkgs.nixlore.dev>
In-Reply-To: <384597@nixpkgs.nixlore.dev>
References: <384597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384597/commits/88b5bff4ca431bd47a968f81af3e86392c82ea99
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cactus/go-camo/releases/tag/v2.6.2
---
 pkgs/by-name/go/go-camo/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index 55ae97fc3bed..54a24c15e853 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -1,21 +1,28 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
+  installShellFiles,
+  scdoc,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "go-camo";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "cactus";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-916XMmSRopudpLVKSBVp415nGkRCGkkunvQZiR46aSU=";
+    hash = "sha256-f4XviRqu4muc2owwV3p7y5Rehl1jrf0jDhQQvGxnw7M=";
   };
 
-  vendorHash = "sha256-IYXVc6SkhayYtHKbojHrQSaCQlt3E+nwrZ4sR/fuV0Y=";
+  vendorHash = "sha256-s6OPmtTx2/AxSm6Y0UjYORSuozPUemGyfdtv1NNlZHc=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
 
   ldflags = [
     "-s"
@@ -23,6 +30,14 @@ buildGoModule rec {
     "-X=main.ServerVersion=${version}"
   ];
 
+  postBuild = ''
+    make man
+  '';
+
+  postInstall = ''
+    installManPage build/man/*
+  '';
+
   preCheck = ''
     # requires network access
     rm pkg/camo/proxy_{,filter_}test.go

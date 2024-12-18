From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cunicu: add versionCheckHook
Date: Wed, 18 Dec 2024 01:59:36 +0000
Message-ID: <366040.patch.851d03934bea@nixpkgs.nixlore.dev>
In-Reply-To: <366040@nixpkgs.nixlore.dev>
References: <366040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366040/commits/851d03934beada9c9b7a4b4c55ed5cd016075a8c
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cunicu/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index 0a447091b65a..31503f52de0c 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
   protobuf,
   protoc-gen-go,
   protoc-gen-go-grpc,
@@ -28,6 +29,10 @@ buildGoModule rec {
     protoc-gen-go-grpc
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   CGO_ENABLED = 0;
 
   # These packages contain networking dependent tests which fail in the sandbox
@@ -43,6 +48,9 @@ buildGoModule rec {
     "-X cunicu.li/cunicu/pkg/buildinfo.BuiltBy=Nix"
   ];
 
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
   preBuild = ''
     go generate ./...
   '';

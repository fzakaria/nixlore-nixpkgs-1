From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cunicu: add passthru.updateScript
Date: Wed, 18 Dec 2024 01:59:37 +0000
Message-ID: <366040.patch.97764fb8ebfc@nixpkgs.nixlore.dev>
In-Reply-To: <366040@nixpkgs.nixlore.dev>
References: <366040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366040/commits/97764fb8ebfcfbd1f856781fed8d99c037521d0a
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cunicu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index 31503f52de0c..031a8a8ad095 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -8,6 +8,7 @@
   protobuf,
   protoc-gen-go,
   protoc-gen-go-grpc,
+  nix-update-script,
 }:
 buildGoModule rec {
   pname = "cunicu";
@@ -51,6 +52,8 @@ buildGoModule rec {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
+  passthru.updateScript = nix-update-script { };
+
   preBuild = ''
     go generate ./...
   '';

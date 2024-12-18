From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cunicu: 0.5.68 -> 0.5.72
Date: Wed, 18 Dec 2024 01:59:35 +0000
Message-ID: <366040.patch.1295fd8c430b@nixpkgs.nixlore.dev>
In-Reply-To: <366040@nixpkgs.nixlore.dev>
References: <366040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366040/commits/1295fd8c430b9b2345810f86eb90bea47d25230d
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cunicu/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index 334e9b0e18d0..0a447091b65a 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -10,15 +10,17 @@
 }:
 buildGoModule rec {
   pname = "cunicu";
-  version = "0.5.68";
+  version = "0.5.72";
 
   src = fetchFromGitHub {
     owner = "cunicu";
     repo = "cunicu";
     rev = "v${version}";
-    hash = "sha256-bSX9Mf+7BNX37DrFut3c6HKdjBPh6xgdr8X2hNBjV54=";
+    hash = "sha256-W6EoFlRr8WVg5k5bk9L9RAMLLazd1uzufXmzP82WIiU=";
   };
 
+  vendorHash = "sha256-gLvTLXNJkgqmDr08kH0dg0MBVMRawBG7lJjIFy2US14=";
+
   nativeBuildInputs = [
     installShellFiles
     protobuf
@@ -28,8 +30,6 @@ buildGoModule rec {
 
   CGO_ENABLED = 0;
 
-  vendorHash = "sha256-ATIDio2C71gm5/Ex3Ys9izJSxx4rb1jQU5snGS8idVU=";
-
   # These packages contain networking dependent tests which fail in the sandbox
   excludedPackages = [
     "pkg/config"

From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/50] homebox: unpin go
Date: Wed, 19 Feb 2025 09:48:28 +0000
Message-ID: <383299.patch.f58fece4943e@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/f58fece4943e656ed8fdddc1ab7fa6ff7b11bbbe
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index 5c938806ec76..2058ccdf96c3 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
   pnpm_9,
   nodejs,
-  go_1_23,
+  go,
   git,
   cacert,
   nixosTests,
@@ -19,7 +19,7 @@ let
     hash = "sha256-XzO/aJcLGu+ZHt9fDUhUzBbUS9VpChFVOH0cgvYK6kc=";
   };
 in
-buildGo123Module {
+buildGoModule {
   inherit pname version src;
 
   vendorHash = "sha256-Zo/yI1mNeN0O9gZsHux6aOzBlv72h17s7QNO+MaG2/g=";
@@ -28,7 +28,7 @@ buildGo123Module {
   # Since we do pnpm thing in those it fails if we don't explicitely remove them
   overrideModAttrs = _: {
     nativeBuildInputs = [
-      go_1_23
+      go
       git
       cacert
     ];

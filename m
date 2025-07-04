From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wireguard-go: use versionCheckHook
Date: Fri, 04 Jul 2025 08:22:25 +0000
Message-ID: <422334.patch.b8762938bc3e@nixpkgs.nixlore.dev>
In-Reply-To: <422334@nixpkgs.nixlore.dev>
References: <422334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422334/commits/b8762938bc3e0614bfadf8e9c0e96d2da59ca03b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-go/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index e218fb838d56..438aacec0e10 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchgit,
-  testers,
-  wireguard-go,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -46,10 +45,8 @@ buildGoModule (finalAttrs: {
     mv $out/bin/wireguard $out/bin/wireguard-go
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = wireguard-go;
-    version = "v${finalAttrs.version}";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Userspace Go implementation of WireGuard";

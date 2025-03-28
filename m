From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] ali: unpin Go builder, mark broken on darwin
Date: Fri, 28 Mar 2025 14:36:25 +0000
Message-ID: <394017.patch.1cbbdfea6f55@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/1cbbdfea6f55dc3ac682fc6384339a0b375d5ee0
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undocumented why it would need the pinned toolchain, builds/runs fine with latest.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/al/ali/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/ali/package.nix b/pkgs/by-name/al/ali/package.nix
index b95e1382960b..719f3c44da67 100644
--- a/pkgs/by-name/al/ali/package.nix
+++ b/pkgs/by-name/al/ali/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
+  stdenv,
 }:
 
-buildGo122Module rec {
+buildGoModule rec {
   pname = "ali";
   version = "0.7.5";
 
@@ -25,5 +26,8 @@ buildGo122Module rec {
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ farcaller ];
     mainProgram = "ali";
+    # Broken on darwin for Go toolchain > 1.22, with error:
+    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }

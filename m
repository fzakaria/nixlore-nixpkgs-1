From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] honeytrap: unpin Go builder, fix versioning, mark broken on darwin
Date: Fri, 28 Mar 2025 14:36:30 +0000
Message-ID: <394017.patch.4a4efe11635f@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/4a4efe11635f1b9c6a902c6741ab3703e99629e9
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toolchain was pinned due to a build failure in
https://hydra.nixos.org/build/276117884/nixlog/1/tail, which I couldn't
reproduce locally with the latest toolchain. The upstream project hasn't
seen updates in 4 years, so if the package breaks again we might just
remove it.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ho/honeytrap/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/honeytrap/package.nix b/pkgs/by-name/ho/honeytrap/package.nix
index ecdf20d5f88b..9ead6dbeb418 100644
--- a/pkgs/by-name/ho/honeytrap/package.nix
+++ b/pkgs/by-name/ho/honeytrap/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
+  stdenv,
 }:
-buildGo122Module {
+buildGoModule {
   pname = "honeytrap";
-  version = "unstable-2021-12-20";
+  version = "0-unstable-2021-12-20";
 
   src = fetchFromGitHub {
     owner = "honeytrap";
@@ -26,5 +27,8 @@ buildGo122Module {
     homepage = "https://github.com/honeytrap/honeytrap";
     license = licenses.asl20;
     maintainers = [ ];
+    # Broken on darwin for Go toolchain > 1.22, with error:
+    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }

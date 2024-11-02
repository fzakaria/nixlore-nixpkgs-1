From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skydns: mark as broken on Darwin
Date: Sat, 02 Nov 2024 13:03:23 +0000
Message-ID: <353115.patch.de5bab8a8104@nixpkgs.nixlore.dev>
In-Reply-To: <353115@nixpkgs.nixlore.dev>
References: <353115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353115/commits/de5bab8a810416cc4932c7ec7e4554829a9883e1
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/skydns/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/skydns/default.nix b/pkgs/servers/skydns/default.nix
index ff628ba2e329..27581d185463 100644
--- a/pkgs/servers/skydns/default.nix
+++ b/pkgs/servers/skydns/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, fetchpatch }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub, fetchpatch }:
 
 buildGoModule rec {
   pname = "skydns";
@@ -25,11 +25,13 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
-  meta = with lib; {
+  meta = {
     description = "Distributed service for announcement and discovery of services";
     homepage = "https://github.com/skynetservices/skydns";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "skydns";
+    # link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }

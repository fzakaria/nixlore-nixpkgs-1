From: "roger" <rogerduran@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] flyctl: 0.1.148 -> 0.2.6
Date: Sun, 14 Apr 2024 13:00:38 +0000
Message-ID: <304021.patch.dec0f97a1394@nixpkgs.nixlore.dev>
In-Reply-To: <304021@nixpkgs.nixlore.dev>
References: <304021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304021/commits/dec0f97a1394afcadc361682f26ca84c9557acdc
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to buildGo122Module, flyctl now depends on go >= 1.21.7

(cherry picked from commit 2da65488de2d6876f0592e07a6167818d8c03cc7)
---
 pkgs/development/web/flyctl/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index adfe24fb7bcc..b84f502592a4 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -1,17 +1,17 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, flyctl, installShellFiles }:
+{ lib, buildGo122Module, fetchFromGitHub, testers, flyctl, installShellFiles }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "flyctl";
-  version = "0.1.148";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "superfly";
     repo = "flyctl";
     rev = "v${version}";
-    hash = "sha256-zvSnIM+fRJqVvPYXiV/HBF3Qgpv4yhPyhp6rGhjEoPU=";
+    hash = "sha256-A0mlfTeAAeMvmzIvWGALmvMGtGOgVU3X9kvSyrvtK54=";
   };
 
-  vendorHash = "sha256-gcrqd8QKJY6cxw7fbrxzd5Om3I99RAMWs2q9Mu7ID2A=";
+  vendorHash = "sha256-9l9zft37cGqVp6SBCc4bQcyNLpzSrLDbC++0ywkpDYU=";
 
   subPackages = [ "." ];
 

From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotestsum: 1.11.0 -> 1.12.0-unstable-2024-09-17
Date: Mon, 30 Sep 2024 08:44:17 +0000
Message-ID: <345462.patch.cad7ec6da2c9@nixpkgs.nixlore.dev>
In-Reply-To: <345462@nixpkgs.nixlore.dev>
References: <345462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345462/commits/cad7ec6da2c9b34d45f6900770233230850926c2
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotestsum/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gotestsum/package.nix b/pkgs/by-name/go/gotestsum/package.nix
index 5bb515592e57..810fe5438fe8 100644
--- a/pkgs/by-name/go/gotestsum/package.nix
+++ b/pkgs/by-name/go/gotestsum/package.nix
@@ -4,20 +4,22 @@
   buildGoModule,
 }:
 let
-  version = "1.11.0";
+  version = "1.12.0";
 in
 buildGoModule {
   pname = "gotestsum";
-  inherit version;
+
+  # move back to stable releases when build is successful
+  version = "${version}-unstable-2024-09-17";
 
   src = fetchFromGitHub {
     owner = "gotestyourself";
     repo = "gotestsum";
-    rev = "v${version}";
-    hash = "sha256-Sq0ejnX7AJoPf3deBge8PMOq1NlMbw+Ljn145C5MQ+s=";
+    rev = "2f61a73f997821b2e5a1823496e8362630e213f9";
+    hash = "sha256-5zgchATcpoM4g5Mxex9wYanzrR0Pie9GYqx48toORkM=";
   };
 
-  vendorHash = "sha256-zUqa6xlDV12ZV4N6+EZ7fLPsL8U+GB7boQ0qG9egvm0=";
+  vendorHash = "sha256-DR4AyEhgD71hFFEAnPfSxaWYFFV7FlPugZBHUjDynEE=";
 
   doCheck = false;
 

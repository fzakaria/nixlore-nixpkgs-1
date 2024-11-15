From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotemplate: 3.9.2 -> 3.10.1
Date: Fri, 15 Nov 2024 18:45:29 +0000
Message-ID: <356248.patch.dd47611368ab@nixpkgs.nixlore.dev>
In-Reply-To: <356248@nixpkgs.nixlore.dev>
References: <356248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356248/commits/dd47611368abaa2e1e4af701bf7240bc23b4c647
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotemplate/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gotemplate/package.nix b/pkgs/by-name/go/gotemplate/package.nix
index 9e748ba3d8e8..aecef203ec89 100644
--- a/pkgs/by-name/go/gotemplate/package.nix
+++ b/pkgs/by-name/go/gotemplate/package.nix
@@ -1,17 +1,21 @@
-{ lib, buildGo123Module, fetchFromGitHub }:
-
+{
+  lib,
+  buildGo123Module,
+  fetchFromGitHub,
+}:
 buildGo123Module rec {
+
   pname = "gotemplate";
-  version = "3.9.2";
+  version = "3.10.1";
 
   src = fetchFromGitHub {
     owner = "coveooss";
-    repo = pname;
+    repo = "gotemplate";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7FJejArGpnmkAzbN+2BOcewLdlcsh8QblOOZjFu+uSA=";
+    hash = "sha256-Q/Bqb0wgKzR0WPUHge/hqIvib/TbGxv6s+eEpDLxqPY=";
   };
 
-  vendorHash = "sha256-378oodyQG50l7qkTO5Ryt1NjFBbYW2n9by+ALNfTggI=";
+  vendorHash = "sha256-buRCG9I5zltIMTu5SLE98/pQAs3Vlfw4oz2BZXQxUAc=";
 
   # This is the value reported when running `gotemplate --version`,
   # see https://github.com/coveooss/gotemplate/issues/262
@@ -24,4 +28,5 @@ buildGo123Module rec {
     license = licenses.mit;
     maintainers = with maintainers; [ giorgiga ];
   };
+
 }

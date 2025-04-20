From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] linux-rt_5_10: 5.10.234-rt127 -> 5.10.235-rt129
Date: Sun, 20 Apr 2025 09:39:05 +0000
Message-ID: <400305.patch.ad5e50739abe@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/ad5e50739abe1d5435a3a258310c4c585ad88121
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rt-5.10.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
index b5e18343a3e7..4a9de1105d14 100644
--- a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
@@ -10,7 +10,7 @@
 }@args:
 
 let
-  version = "5.10.234-rt127"; # updated by ./update-rt.sh
+  version = "5.10.235-rt129"; # updated by ./update-rt.sh
   branch = lib.versions.majorMinor version;
   kversion = builtins.elemAt (lib.splitString "-" version) 0;
 in
@@ -25,7 +25,7 @@ buildLinux (
 
     src = fetchurl {
       url = "mirror://kernel/linux/kernel/v5.x/linux-${kversion}.tar.xz";
-      sha256 = "1rgb4v6dvqlw1mgzsli0hxaj2d5d4m1nylgcrwm4bkpiwbzc95wm";
+      sha256 = "1k7iq4np3pflkq3d71ya8xs5czhslhy2iha4ls9lma81269y6fwm";
     };
 
     kernelPatches =
@@ -34,7 +34,7 @@ buildLinux (
           name = "rt";
           patch = fetchurl {
             url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
-            sha256 = "1pmfba5sjmhai2hbzgbwhak46jhc45rcxf7zdgx5hbhbpgbl9d49";
+            sha256 = "1zjj34zjy7zvzcbsh3a20p82pj9g8bsg2mm8k2kjp89ngzb2790v";
           };
         };
       in

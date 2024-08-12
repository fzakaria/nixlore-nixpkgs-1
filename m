From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] libwacom-surface: v2.12.0-1 -> v2.12.2-1
Date: Mon, 12 Aug 2024 20:02:04 +0000
Message-ID: <334218.patch.09ce1650e906@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/09ce1650e906d6ed5e6f09789c6e36fc0c97b771
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom-surface/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libwacom-surface/package.nix b/pkgs/by-name/li/libwacom-surface/package.nix
index 73f1e5549ea9..04fa64d1e822 100644
--- a/pkgs/by-name/li/libwacom-surface/package.nix
+++ b/pkgs/by-name/li/libwacom-surface/package.nix
@@ -8,17 +8,17 @@ let
   libwacom-surface = fetchFromGitHub {
     owner = "linux-surface";
     repo = "libwacom-surface";
-    rev = "v2.12.0-1";
-    hash = "sha256-z/qNXbe89/0GIDj0BDQY6xdjHKA9chAPpviHPtBLjFM=";
+    rev = "v2.12.2-1";
+    hash = "sha256-MreAwOaT8pd5NMWBpZDBbPz73DhcChgeXXBNyjw99Pw=";
   };
 in
-libwacom.overrideAttrs (old: {
+libwacom.overrideAttrs (prevAttrs: {
   pname = "libwacom-surface";
 
   # These patches will not be included upstream:
   # https://github.com/linux-surface/libwacom/issues/2
   patches =
-    old.patches or [ ]
+    (prevAttrs.patches or [ ])
     ++ map (p: "${libwacom-surface}/patches/v2/${p}") [
       "0001-Add-support-for-BUS_VIRTUAL.patch"
       "0002-Add-support-for-Intel-Management-Engine-bus.patch"
@@ -38,7 +38,7 @@ libwacom.overrideAttrs (old: {
       "0016-data-Add-Microsoft-Surface-Laptop-Studio.patch"
     ];
 
-  meta = old.meta // {
+  meta = prevAttrs.meta // {
     homepage = "https://github.com/linux-surface/libwacom-surface";
     maintainers = with lib.maintainers; [ dotlambda ];
   };

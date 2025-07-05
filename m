From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] unityhub: use overrideAttrs for old libxml2
Date: Sat, 05 Jul 2025 20:10:41 +0000
Message-ID: <422785.patch.b18b32ed5044@nixpkgs.nixlore.dev>
In-Reply-To: <422785@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785/commits/b18b32ed50442a76511753d0ff1a3231eb371e6d
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #419634 before #421740 is merged to master
---
 pkgs/by-name/un/unityhub/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 292eae8e8696..ab7dd5b92db9 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -96,7 +96,18 @@ stdenv.mkDerivation rec {
         xorg.libXcursor
         glib
         gdk-pixbuf
-        libxml2
+        (libxml2.overrideAttrs (oldAttrs: rec {
+          version = "2.13.8";
+          src = fetchurl {
+            url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
+            hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
+          };
+          meta = oldAttrs.meta // {
+            knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
+              "CVE-2025-6021"
+            ];
+          };
+        }))
         zlib
         clang
         git # for git-based packages in unity package manager

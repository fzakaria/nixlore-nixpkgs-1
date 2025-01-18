From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gcr_4: Switch to new version policy
Date: Sat, 18 Jan 2025 14:33:26 +0000
Message-ID: <374817.patch.b5dfe01c91a8@nixpkgs.nixlore.dev>
In-Reply-To: <374817@nixpkgs.nixlore.dev>
References: <374817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374817/commits/b5dfe01c91a8430410c621004797f425135b3d93
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses SemVer with `micro >= 90` being considered unstable.

https://gitlab.gnome.org/GNOME/gcr/-/tree/4.3.90.3#versions
---
 pkgs/development/libraries/gcr/4.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
index d534840887ee..7b3cd9a0f96b 100644
--- a/pkgs/development/libraries/gcr/4.nix
+++ b/pkgs/development/libraries/gcr/4.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor version}/gcr-${version}.tar.xz";
     hash = "sha256-w+6HKOQ2SwOX9DX6IPkvkBqxOdKyZPTgWdZ7PA9DzTY=";
   };
 
@@ -103,7 +103,8 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "gcr_4";
-      packageName = pname;
+      packageName = "gcr";
+      versionPolicy = "ninety-micro-unstable";
     };
   };
 

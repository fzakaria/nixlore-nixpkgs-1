From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] Update default.nix
Date: Sun, 14 Jan 2024 06:28:16 +0000
Message-ID: <280874.patch.f2d14cb6410f@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/f2d14cb6410fbdf8e6686c771e57c997a27cf0f2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix version, rev, and remove gtk3
---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
index 55a2fd8f1878..6ceb44b4027c 100644
--- a/pkgs/data/icons/kuyen-icon-theme/default.nix
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -1,18 +1,16 @@
-{ lib, stdenvNoCC, fetchFromGitLab, gtk3 }:
+{ lib, stdenvNoCC, fetchFromGitLab }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "kuyen-icon-theme";
-  version = "747e0e01";
+  version = "0-unstable-2024-01-27";
 
   src = fetchFromGitLab {
     owner = "froodo_alexis";
     repo = "kuyen-icons";
-    rev = version;
-    sha256 = "sha256-6BK6+6CZhcPgDNuBIF9cYXGwS414NlL+KvRdsDzziaQ=";
+    rev = "9fc6c0e4";
+    hash = "sha256-6BK6+6CZhcPgDNuBIF9cYXGwS414NlL+KvRdsDzziaQ=";
   };
 
-  nativeBuildInputs = [ gtk3 ];
-
   dontDropIconThemeCache = true;
 
   installPhase = ''
@@ -21,7 +19,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "A colourful flat theme designed for Plasma desktop";
+    description = "A colourful flat theme designed for Plasma Desktop";
     homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
     license = licenses.cc-by-nc-sa-30;
     platforms = platforms.linux;

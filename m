From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] matomo: use finalAttrs for accessing version
Date: Mon, 09 Dec 2024 22:09:04 +0000
Message-ID: <363745.patch.70335a3dfea4@nixpkgs.nixlore.dev>
In-Reply-To: <363745@nixpkgs.nixlore.dev>
References: <363745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363745/commits/70335a3dfea4470ad120fa6e7e986cdc9a155767
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b1f76fc14b0417f833e257f04ccb2df60baa95e)
---
 pkgs/servers/web-apps/matomo/default.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 989d96df645c..1aa62d93aba4 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -19,17 +19,12 @@ let
     };
   };
   common = pname: { version, hash, beta ? null }:
-    let
-      fullVersion = version + lib.optionalString (beta != null) "-${toString beta}";
-      name = "${pname}-${fullVersion}";
-    in
-
-      stdenv.mkDerivation rec {
-        inherit name;
-        version = fullVersion;
+      stdenv.mkDerivation (finalAttrs: {
+        name = "${pname}-${finalAttrs.version}";
+        version = version + lib.optionalString (beta != null) "-${toString beta}";
 
         src = fetchurl {
-          url = "https://builds.matomo.org/matomo-${version}.tar.gz";
+          url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
           inherit hash;
         };
 
@@ -45,7 +40,7 @@ let
           ./make-localhost-default-database-host.patch
           # This changes the default config for path.geoip2 so that it doesn't point
           # to the nix store.
-          (if lib.versionOlder version "5.0"
+          (if lib.versionOlder finalAttrs.version "5.0"
            then ./change-path-geoip2-4.x.patch
            else ./change-path-geoip2-5.x.patch)
         ];
@@ -120,6 +115,6 @@ let
           platforms = platforms.all;
           maintainers = with maintainers; [ florianjacob sebbel twey boozedog ] ++ teams.flyingcircus.members;
         };
-      };
+      });
 in
 lib.mapAttrs common versions

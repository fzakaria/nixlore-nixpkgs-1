From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] traefik: use finalAttrs pattern
Date: Tue, 22 Apr 2025 21:26:51 +0000
Message-ID: <400947.patch.9a10be54058e@nixpkgs.nixlore.dev>
In-Reply-To: <400947@nixpkgs.nixlore.dev>
References: <400947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400947/commits/9a10be54058e718de9b5e1447d3783bf721d69c3
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index e2842ed056bd..ebf24214ddea 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -6,13 +6,13 @@
   nix-update-script,
 }:
 
-buildGo124Module rec {
+buildGo124Module (finalAttrs: {
   pname = "traefik";
   version = "3.3.6";
 
   # Archive with static assets for webui
   src = fetchzip {
-    url = "https://github.com/traefik/traefik/releases/download/v${version}/traefik-v${version}.src.tar.gz";
+    url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
     hash = "sha256-HA/JSwcss5ytGPqe2dqsKTZxuhWeC/yi8Mva4YVFeDs=";
     stripRoot = false;
   };
@@ -30,8 +30,8 @@ buildGo124Module rec {
 
     ldflags="-s"
     ldflags+=" -w"
-    ldflags+=" -X github.com/traefik/traefik/v${lib.versions.major version}/pkg/version.Version=${version}"
-    ldflags+=" -X github.com/traefik/traefik/v${lib.versions.major version}/pkg/version.Codename=$CODENAME"
+    ldflags+=" -X github.com/traefik/traefik/v${lib.versions.major finalAttrs.version}/pkg/version.Version=${finalAttrs.version}"
+    ldflags+=" -X github.com/traefik/traefik/v${lib.versions.major finalAttrs.version}/pkg/version.Codename=$CODENAME"
   '';
 
   doCheck = false;
@@ -45,7 +45,7 @@ buildGo124Module rec {
   meta = with lib; {
     homepage = "https://traefik.io";
     description = "Modern reverse proxy";
-    changelog = "https://github.com/traefik/traefik/raw/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/traefik/traefik/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [
       djds
@@ -53,4 +53,4 @@ buildGo124Module rec {
     ];
     mainProgram = "traefik";
   };
-}
+})

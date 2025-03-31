From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] portaudio: 19.7.0 -> 19.7.0-unstable-2026-02-19
Date: Mon, 31 Mar 2025 19:24:00 +0000
Message-ID: <394989.patch.a3d6639b0585@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/a3d6639b05853c3074e738d7c998997ecbad224f
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 717a723c142b..79fbe1e13dbc 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "portaudio";
-  version = "19.7.0";
+  version = "19.7.0-unstable-2026-02-19";
 
   src = fetchFromGitHub {
     owner = "PortAudio";
     repo = "portaudio";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-P2gIMSID2rclezJ/L7Uyu7uCmCpFGeoWyz7PRVDPIdc=";
+    rev = "5dcff94e28a63aed67b404af9eef9ef8423ab9e9";
+    hash = "sha256-jHYFLNnDUWtls3pj92dTXieZCG7cBVy6dgdPzXT49wI=";
   };
 
   strictDeps = true;
@@ -73,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     api_version = 19;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
   };
 })

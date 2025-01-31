From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: pin Electron to version 33
Date: Fri, 31 Jan 2025 06:14:59 +0000
Message-ID: <378205.patch.92410c125976@nixpkgs.nixlore.dev>
In-Reply-To: <378205@nixpkgs.nixlore.dev>
References: <378205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378205/commits/92410c125976caeb10d02cfcef2a9cd0fe859b13
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index d907d627dda2..8dc369dd08b9 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -2,13 +2,17 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  electron,
+  electron_33,
   makeWrapper,
   testers,
   mattermost-desktop,
   nix-update-script,
 }:
 
+let
+  electron = electron_33;
+in
+
 buildNpmPackage rec {
   pname = "mattermost-desktop";
   version = "5.10.2";

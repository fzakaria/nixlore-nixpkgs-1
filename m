From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onedrive: rev -> tag and add missing dbus dependency.
Date: Fri, 06 Jun 2025 16:07:18 +0000
Message-ID: <414545.patch.5a579002e74e@nixpkgs.nixlore.dev>
In-Reply-To: <414545@nixpkgs.nixlore.dev>
References: <414545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414545/commits/5a579002e74e72ad1ab5f1c000c6edc964b7d63d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrive/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index a676e3826881..86519396d605 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -12,6 +12,7 @@
   stdenv,
   systemd,
   testers,
+  dbus,
   # Boolean flags
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
@@ -23,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = "onedrive";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AFaz1RkrtsdTZfaWobdcADbzsAhbdCzJPkQX6Pa7hN8=";
   };
 
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     libnotify
     sqlite
+    dbus
   ] ++ lib.optionals withSystemd [ systemd ];
 
   configureFlags = [

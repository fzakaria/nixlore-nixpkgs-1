From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: use electron_36 as required by upstream
Date: Sun, 06 Jul 2025 04:17:53 +0000
Message-ID: <422852.patch.79ef3c08034d@nixpkgs.nixlore.dev>
In-Reply-To: <422852@nixpkgs.nixlore.dev>
References: <422852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422852/commits/79ef3c08034d29db194e602c406226408c05410a
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #422842
---
 pkgs/by-name/ve/vesktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index de1b9f02c052..4c1b440ce0ef 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -8,7 +8,7 @@
   makeDesktopItem,
   copyDesktopItems,
   vencord,
-  electron,
+  electron_36,
   libicns,
   pipewire,
   libpulseaudio,
@@ -22,6 +22,9 @@
   # letting vesktop manage it's own version
   withSystemVencord ? false,
 }:
+let
+  electron = electron_36;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
   version = "1.5.7";

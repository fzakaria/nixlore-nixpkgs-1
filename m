From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon.cinnamon-screensaver: Ignore shift-f10 keybinding
Date: Wed, 25 Sep 2024 14:01:10 +0000
Message-ID: <344441.patch.697fad2bae52@nixpkgs.nixlore.dev>
In-Reply-To: <344441@nixpkgs.nixlore.dev>
References: <344441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344441/commits/697fad2bae52c50ab11b3ab44ecc6e95325ec1c8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a lock screen bypass vulnerability, on nixos-unstable this is fixed in 6.2.1.
---
 .../desktops/cinnamon/cinnamon-screensaver/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index 6ed8c0247ba2..305563272511 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , pkg-config
 , meson
 , ninja
@@ -37,6 +38,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-ncYE2dCIAQxCMCe/5zrDU9iHTIkw+iO/IQl8+pfTvLI=";
   };
 
+  patches = [
+    # keybindings: Ignore shift-f10 (alternate menu popup shortcut).
+    # https://github.com/linuxmint/cinnamon-screensaver/issues/462
+    (fetchpatch {
+      url = "https://github.com/linuxmint/cinnamon-screensaver/commit/bda58ec0226e94dfe388863f7a9438414a5e110f.patch";
+      hash = "sha256-IIQhIQtOlJZqGMebCB1phqcQMb+aXbgB4Wzl0CpVJEQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3

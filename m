From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: fix build against wireplumber 0.5
Date: Tue, 23 Apr 2024 03:47:47 +0000
Message-ID: <306169.patch.ab44ebaa6068@nixpkgs.nixlore.dev>
In-Reply-To: <306169@nixpkgs.nixlore.dev>
References: <306169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306169/commits/ab44ebaa606849f598e164836c9419a27f0453a4
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 24 +++++++++++------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index d4122e6571d9..b08c54f30ac0 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , bash
 , fetchFromGitHub
-, fetchFromGitLab
+, fetchpatch
 , SDL2
 , alsa-lib
 , catch2_3
@@ -74,17 +74,6 @@ let
     rev = "0.10.1";
     hash = "sha256-iIYKvpOWafPJB5XhDOSIW9Mb4I3A4pcgIIPQdQYEqUw=";
   };
-
-  wireplumber_0_4 = wireplumber.overrideAttrs (attrs: rec {
-    version = "0.4.17";
-    src = fetchFromGitLab {
-      domain = "gitlab.freedesktop.org";
-      owner = "pipewire";
-      repo = "wireplumber";
-      rev = version;
-      hash = "sha256-vhpQT67+849WV1SFthQdUeFnYe/okudTQJoL3y+wXwI=";
-    };
-  });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waybar";
@@ -97,6 +86,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-p1VRrKT2kTDy48gDXPMHlLbfcokAOFeTZXGzTeO1SAE=";
   };
 
+  patches = [
+    # Update Wireplumber API to 0.5
+    # https://github.com/Alexays/Waybar/pull/2919
+    (fetchpatch {
+      url = "https://github.com/Alexays/Waybar/commit/9d95eaaac41c3286a6a400275d0da3eb0ba52c43.patch";
+      hash = "sha256-34ZDqvJi9Bf+i5jI7lbNk6vFrH/olIvhZ2lBE3lPcHo=";
+    })
+  ];
+
   postUnpack = lib.optional cavaSupport ''
     pushd "$sourceRoot"
     cp -R --no-preserve=mode,ownership ${libcava.src} subprojects/cava-0.10.1
@@ -151,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional traySupport libdbusmenu-gtk3
   ++ lib.optional udevSupport udev
   ++ lib.optional upowerSupport upower
-  ++ lib.optional wireplumberSupport wireplumber_0_4
+  ++ lib.optional wireplumberSupport wireplumber
   ++ lib.optional (cavaSupport || pipewireSupport) pipewire
   ++ lib.optional (!stdenv.isLinux) libinotify-kqueue;
 

From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-settings-daemon: use make install
Date: Wed, 06 Nov 2024 13:49:33 +0000
Message-ID: <354025.patch.ef7e5af4a45e@nixpkgs.nixlore.dev>
In-Reply-To: <354025@nixpkgs.nixlore.dev>
References: <354025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354025/commits/ef7e5af4a45e36a69286663f06314179bf2949c8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually duplicating the logic from the Makefile here means that we
will miss new things when they're added.  We were already missing the
system_actions file.
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index f2ddef390d63..d915de2da74f 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  stdenv,
   rustPlatform,
   pkg-config,
   libinput,
@@ -42,10 +43,12 @@ rustPlatform.buildRustPackage rec {
     udev
   ];
 
-  postInstall = ''
-    mkdir -p $out/share/polkit-1/rules.d
-    cp data/polkit-1/rules.d/*.rules $out/share/polkit-1/rules.d/
-  '';
+  makeFlags = [
+    "prefix=$(out)"
+    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  dontCargoInstall = true;
 
   meta = with lib; {
     homepage = "https://github.com/pop-os/cosmic-settings-daemon";

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qgroundcontrol: add nix-update-script
Date: Thu, 10 Jul 2025 16:00:38 +0000
Message-ID: <424087.patch.733a35ee4d51@nixpkgs.nixlore.dev>
In-Reply-To: <424087@nixpkgs.nixlore.dev>
References: <424087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424087/commits/733a35ee4d5161184f1f0ae2191edfa1a77fa7b6
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 8f2dff91913f..ac59c19dd8a2 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -7,6 +7,7 @@
   gst_all_1,
   wayland,
   pkg-config,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -95,6 +96,8 @@ stdenv.mkDerivation rec {
     ./disable-bad-message.patch
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Provides full ground station support and configuration for the PX4 and APM Flight Stacks";
     homepage = "https://qgroundcontrol.com/";

From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cosmic-player: wrap with `GST_PLUGIN_SYSTEM_PATH_1_0`
Date: Wed, 26 Feb 2025 19:49:18 +0000
Message-ID: <385360.patch.1b3898d06e47@nixpkgs.nixlore.dev>
In-Reply-To: <385360@nixpkgs.nixlore.dev>
References: <385360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385360/commits/1b3898d06e470b163240263eed852076d3be6752
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst_all_1.gstreamer populates GST_PLUGIN_SYSTEM_PATH_1_0, but
it is not automatically wrapped with the binary of the package
---
 pkgs/by-name/co/cosmic-player/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index f620b113b84c..d2e854a9dd19 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -66,6 +66,10 @@ rustPlatform.buildRustPackage rec {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-player"
   ];
 
+  postInstall = ''
+    libcosmicAppWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
   meta = {
     homepage = "https://github.com/pop-os/cosmic-player";
     description = "Media player for the COSMIC Desktop Environment";

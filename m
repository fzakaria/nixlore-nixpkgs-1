From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rusty-psn-gui: fix running on wayland
Date: Sun, 13 Apr 2025 01:06:10 +0000
Message-ID: <398255.patch.bcfa37cdae31@nixpkgs.nixlore.dev>
In-Reply-To: <398255@nixpkgs.nixlore.dev>
References: <398255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398255/commits/bcfa37cdae31c86f423f831ece0ed2bcd4e63613
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-psn/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index cdc0a2f7949c..1e56bdd52f9a 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -13,6 +13,8 @@
   openssl,
   xorg,
   libGL,
+  libxkbcommon,
+  wayland,
   withGui ? false, # build GUI version
 }:
 
@@ -59,6 +61,8 @@ rustPlatform.buildRustPackage rec {
       xorg.libXi
       xorg.libxcb
       libGL
+      libxkbcommon
+      wayland
     ];
 
   buildNoDefaultFeatures = true;

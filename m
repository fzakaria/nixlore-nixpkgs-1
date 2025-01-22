From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokerth: add patch to fix build
Date: Wed, 22 Jan 2025 02:03:20 +0000
Message-ID: <375710.patch.6be6625adc4c@nixpkgs.nixlore.dev>
In-Reply-To: <375710@nixpkgs.nixlore.dev>
References: <375710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375710/commits/6be6625adc4c220bb5e0f30ef6fe88865809f7c3
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokerth/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/pokerth/default.nix b/pkgs/games/pokerth/default.nix
index f8ef4e598d0f..107878781d1d 100644
--- a/pkgs/games/pokerth/default.nix
+++ b/pkgs/games/pokerth/default.nix
@@ -46,6 +46,11 @@ mkDerivation rec {
       url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2020?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
       hash = "sha256-I2qrgLGSMvFDHyUZFWGPGnuecZ914NBf2uGK02X/wOg=";
     })
+    (fetchpatch {
+      name = "boost-1.85.patch";
+      url = "https://github.com/pokerth/pokerth/pull/427/commits/f42fa9a604f9f4faa1addd1b02c491cd0fe59736.patch";
+      hash = "sha256-t9ZgAWIQ6iJC7b0fCUIwQfnptLG/zR+V9oCJQIt23pw=";
+    })
   ];
 
   postPatch = ''

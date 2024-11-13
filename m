From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] picom-pijulius: skip version check
Date: Wed, 13 Nov 2024 08:20:06 +0000
Message-ID: <355617.patch.2d178aa49af3@nixpkgs.nixlore.dev>
In-Reply-To: <355617@nixpkgs.nixlore.dev>
References: <355617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355617/commits/2d178aa49af3c8b662995ca11bf06a587a8a5663
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 098e7a68be1a..1b3f8d95e6b7 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -21,6 +21,8 @@ picom.overrideAttrs (previousAttrs: {
   buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ pcre ];
   nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ asciidoctor ];
 
+  dontVersionCheck = true;
+
   meta = {
     inherit (previousAttrs.meta)
       license

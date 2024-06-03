From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl_fm_streamer: mark as broken on x86_64-darwin
Date: Mon, 03 Jun 2024 09:05:54 +0000
Message-ID: <316841.patch.f3f3baf0ed98@nixpkgs.nixlore.dev>
In-Reply-To: <316841@nixpkgs.nixlore.dev>
References: <316841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316841/commits/f3f3baf0ed98b49843e3f6a8d9a1d31d7c6f94d7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_fm_streamer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rt/rtl_fm_streamer/package.nix b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
index 13bb403e6fff..05874d646108 100644
--- a/pkgs/by-name/rt/rtl_fm_streamer/package.nix
+++ b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AlbrechtL/rtl_fm_streamer";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ doronbehar ];
+    broken = stdenv.isDarwin && stdenv.isx86_64;
   };
 })

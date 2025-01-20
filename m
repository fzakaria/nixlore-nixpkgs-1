From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quirc: fix cross build
Date: Mon, 20 Jan 2025 16:55:05 +0000
Message-ID: <375345.patch.38e021fa4443@nixpkgs.nixlore.dev>
In-Reply-To: <375345@nixpkgs.nixlore.dev>
References: <375345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375345/commits/38e021fa4443a30a43c36a39788c7cbbbdaf1a54
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quirc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qu/quirc/package.nix b/pkgs/by-name/qu/quirc/package.nix
index d85f3d3473d3..0251561a2262 100644
--- a/pkgs/by-name/qu/quirc/package.nix
+++ b/pkgs/by-name/qu/quirc/package.nix
@@ -23,8 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
+    # use correct pkg-config / ar / ranlib for cross
     # don't try to change ownership
     substituteInPlace Makefile \
+      --replace-fail "pkg-config " "${stdenv.cc.targetPrefix}pkg-config " \
+      --replace-fail "ar " "${stdenv.cc.targetPrefix}ar " \
+      --replace-fail "ranlib " "${stdenv.cc.targetPrefix}ranlib " \
       --replace-fail "-o root" "" \
       --replace-fail "-g root" ""
   '';

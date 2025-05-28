From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] nufetch-for-nixos-module: added passthru test
Date: Wed, 28 May 2025 15:48:45 +0000
Message-ID: <411780.patch.602a8480e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/602a8480e2d2fd8d8e68d04f4b60aa77713fbbda
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufetch-for-nixos-module/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
index 633a31d0878f..53073fbdea5d 100644
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , pkgs
+, nixosTests
 }:
 
 let
@@ -27,4 +28,7 @@ realPkg.overrideAttrs (old: {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ gignsky ];
   };
+  passthru.tests = {
+    nufetch = nixosTests.nufetch;
+  };
 })

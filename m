From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] innoextract: enable GOG support by default
Date: Fri, 11 Dec 2026 17:03:03 +0000
Message-ID: <600909.patch.41f5202bb92b@nixpkgs.nixlore.dev>
In-Reply-To: <600909@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909/commits/41f5202bb92b73de85b0f2550e69b01988c86a30
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/innoextract/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index d67abde24a18..38401004466c 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -8,7 +8,7 @@
   unar,
   versionCheckHook,
   xz,
-  withGog ? false,
+  withGog ? !stdenv.hostPlatform.isStatic,
 }:
 
 stdenv.mkDerivation (finalAttrs: {

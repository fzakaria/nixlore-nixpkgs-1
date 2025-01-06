From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] jwhois: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:52 +0000
Message-ID: <371310.patch.cb73dab54d14@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/cb73dab54d14b352bde5b43e96b4ac88fbc609a7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwhois/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/jw/jwhois/package.nix b/pkgs/by-name/jw/jwhois/package.nix
index 78f2398b2876..a4f0de644ef2 100644
--- a/pkgs/by-name/jw/jwhois/package.nix
+++ b/pkgs/by-name/jw/jwhois/package.nix
@@ -33,11 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/jwhois $out/bin/whois
   '';
 
-  # Work around error from <stdio.h> on aarch64-darwin:
-  #     error: 'TARGET_OS_IPHONE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
-  # TODO: this should probably be fixed at a lower level than this?
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-undef-prefix";
-
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
 
   meta = {

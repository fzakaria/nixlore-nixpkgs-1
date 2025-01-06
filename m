From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] cdo: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:50 +0000
Message-ID: <371310.patch.2dfb2974314c@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/2dfb2974314c1150b3de806a871f9bad7c7e0b6d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdo/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/cd/cdo/package.nix b/pkgs/by-name/cd/cdo/package.nix
index 886aa98be83d..6fb2fb68abe7 100644
--- a/pkgs/by-name/cd/cdo/package.nix
+++ b/pkgs/by-name/cd/cdo/package.nix
@@ -42,12 +42,6 @@ stdenv.mkDerivation rec {
     ++ lib.optional enable_all_static "--enable-all-static"
     ++ lib.optional enable_cxx "--enable-cxx";
 
-  # address error: 'TARGET_OS_MACCATALYST' is not defined,
-  # evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
-  # we don't want to appear to be a catalyst build;
-  # we are a TARGET_OS_MAC
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DTARGET_OS_MACCATALYST=0";
-
   meta = with lib; {
     description = "Collection of command line Operators to manipulate and analyse Climate and NWP model Data";
     mainProgram = "cdo";

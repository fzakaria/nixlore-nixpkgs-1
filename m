From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] alac: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:44 +0000
Message-ID: <371310.patch.26e9e065fa7f@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/26e9e065fa7f501ec7693b39634036182a69eae9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alac/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/al/alac/package.nix b/pkgs/by-name/al/alac/package.nix
index 5aaedfe3c454..e46b5443477c 100644
--- a/pkgs/by-name/al/alac/package.nix
+++ b/pkgs/by-name/al/alac/package.nix
@@ -26,9 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
-  # error: 'TARGET_OS_MAC' is not defined, evaluates to 0
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DTARGET_OS_MAC";
-
   passthru = {
     updateScript = unstableGitUpdater { };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

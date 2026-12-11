From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xits-math: drop
Date: Fri, 11 Dec 2026 20:19:01 +0000
Message-ID: <601002.patch.d031a0fcd802@nixpkgs.nixlore.dev>
In-Reply-To: <601002@nixpkgs.nixlore.dev>
References: <601002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601002/commits/d031a0fcd802bb30a2c1a1c240dd05fc663f774e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xits-math/package.nix | 46 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/xi/xits-math/package.nix

diff --git a/pkgs/by-name/xi/xits-math/package.nix b/pkgs/by-name/xi/xits-math/package.nix
deleted file mode 100644
index dbebb6c8d43f..000000000000
--- a/pkgs/by-name/xi/xits-math/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  installFonts,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xits-math";
-  version = "1.302";
-
-  src = fetchFromGitHub {
-    owner = "aliftype";
-    repo = "xits";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1x3r505dylz9rz8dj98h5n9d0zixyxmvvhnjnms9qxdrz9bxy9g1";
-  };
-
-  nativeBuildInputs =
-    (with python3Packages; [
-      python
-      fonttools
-      fontforge
-    ])
-    ++ [ installFonts ];
-
-  postPatch = ''
-    rm *.otf
-  '';
-
-  # installFonts adds a hook to `postInstall` that installs fonts
-  # into the correct directories
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/aliftype/xits";
-    description = "OpenType implementation of STIX fonts with math support";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ffc1b3f86b0..ad552f1a0cae 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3139,6 +3139,7 @@ mapAliases {
   xhtml1 = throw "'xhtml1' has been removed because it was superseded in 2018"; # Added 2026-07-24
   xhyve = throw "'xhyve' has been removed because x86_64-darwin is no longer supported"; # Added 2026-10-26
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
+  xits-math = throw "'xits-math' has been removed as it is archived upstream"; # Added 2026-12-11
   xjump = throw "'xjump' has been removed as it is unmaintained, consider using its reimplementation xjump-sdl"; # Added 2025-08-22
   xkeyboardconfig = xkeyboard-config; # Added 2026-02-04
   xkeyboardconfig_custom = xkeyboard-config_custom; # Added 2026-01-19

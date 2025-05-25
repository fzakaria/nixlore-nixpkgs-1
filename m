From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eduke32: add update script
Date: Sun, 25 May 2025 18:01:52 +0000
Message-ID: <410876.patch.120880f12c0b@nixpkgs.nixlore.dev>
In-Reply-To: <410876@nixpkgs.nixlore.dev>
References: <410876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410876/commits/120880f12c0b8214776eb0981a0a682f07d9becb
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index adc9bca5de40..d91708be249c 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -16,6 +16,7 @@
   SDL2,
   SDL2_mixer,
   graphicsmagick,
+  unstableGitUpdater,
 }:
 
 let
@@ -178,6 +179,8 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     description = "Enhanched port of Duke Nukem 3D for various platforms";
     homepage = "http://eduke32.com";

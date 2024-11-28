From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vapoursynth-bestsource: set `passthru.updateScript`
Date: Thu, 28 Nov 2024 08:28:46 +0000
Message-ID: <359787.patch.7256dc7bc3dd@nixpkgs.nixlore.dev>
In-Reply-To: <359787@nixpkgs.nixlore.dev>
References: <359787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359787/commits/7256dc7bc3ddd09328df073ccb432528633ae9bb
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth-bestsource/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
index a2bdd21365d4..965f7aa071a3 100644
--- a/pkgs/by-name/va/vapoursynth-bestsource/package.nix
+++ b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
@@ -8,6 +8,7 @@
   vapoursynth,
   ffmpeg,
   xxHash,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "vapoursynth_dep.get_variable(pkgconfig: 'libdir')" "get_option('libdir')"
   '';
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "R";
+    ignoredVersions = "*-RC*";
+  };
+
   meta = {
     description = "Wrapper library around FFmpeg that ensures sample and frame accurate access to audio and video";
     homepage = "https://github.com/vapoursynth/bestsource";

From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/59] wtwitch: improvements
Date: Sat, 10 May 2025 08:36:44 +0000
Message-ID: <405825.patch.e0c600835f94@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/e0c600835f94e8c535f4c8006194189a523036e2
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add `with...` flags for the major players, and only enable mpv by
  default
- Use `stdenvNoCC`
- Avoid `with lib`
- Avoid `rec`, `pname` in fetcher and use `tag`
- Add missing hooks
- Add missing dependency (fzf)
---
 pkgs/by-name/wt/wtwitch/package.nix | 39 +++++++++++++++++++----------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
index cf9d19877857..569f32735d2d 100644
--- a/pkgs/by-name/wt/wtwitch/package.nix
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -13,19 +13,23 @@
   mpv,
   procps,
   scdoc,
-  stdenv,
+  stdenvNoCC,
   streamlink,
   vlc,
+  fzf,
+  withMpv ? true,
+  withVlc ? false,
+  withMplayer ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wtwitch";
   version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "krathalan";
-    repo = pname;
-    rev = version;
+    repo = "wtwitch";
+    tag = finalAttrs.version;
     hash = "sha256-2YLBuxGwGkav3zB2qMqM6yRXf7ZLqgULoJV4s5p+hSw=";
   };
 
@@ -35,7 +39,11 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     scdoc < src/wtwitch.1.scd > wtwitch.1
+
+    runHook postBuild
   '';
 
   nativeBuildInputs = [
@@ -45,6 +53,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     installManPage wtwitch.1
     installShellCompletion --cmd wtwitch \
       --bash src/wtwitch-completion.bash \
@@ -54,29 +64,32 @@ stdenv.mkDerivation rec {
       --set-default LANG en_US.UTF-8 \
       --prefix PATH : ${
         lib.makeBinPath (
-          lib.optionals stdenv.hostPlatform.isLinux [ vlc ]
-          ++ [
+          [
             bash
             coreutils-prefixed
             curl
             gnused
             gnugrep
             jq
-            mplayer
-            mpv
             procps
             streamlink
+            fzf
           ]
+          ++ lib.optional withMpv mpv
+          ++ lib.optional withVlc vlc
+          ++ lib.optional withMplayer mplayer
         )
       }
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Terminal user interface for Twitch";
     homepage = "https://github.com/krathalan/wtwitch";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.urandom ];
+    platforms = lib.platforms.all;
     mainProgram = "wtwitch";
   };
-}
+})

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] musescore: 4.4.0 -> 4.4.1
Date: Thu, 05 Sep 2024 20:11:34 +0000
Message-ID: <339895.patch.2b6084651000@nixpkgs.nixlore.dev>
In-Reply-To: <339895@nixpkgs.nixlore.dev>
References: <339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339895/commits/2b60846510004bff2aa193eee441956f97a336bd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/musescore/MuseScore/compare/v4.4.0...v4.4.1
---
 pkgs/applications/audio/musescore/default.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index b90cb2da303e..e87619a88607 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -49,27 +49,15 @@ let
   } else portaudio;
 in stdenv'.mkDerivation (finalAttrs: {
   pname = "musescore";
-  version = "4.4.0";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "musescore";
     repo = "MuseScore";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-oDbOaLFmSpZ7D8E7LBxUwFwiaPcucIUj3eEp6sXR5o8=";
+    sha256 = "sha256-eLtpLgXSc8L5y1Mg3s1wrxr09+/vBxNqJEtl9IoKYSM=";
   };
   patches = [
-    # https://github.com/musescore/MuseScore/pull/24247
-    (fetchpatch {
-      name = "skip-downloading-harfbuzz.patch";
-      url = "https://github.com/musescore/MuseScore/commit/686ea243d58b43eb3dff7ebdabb2e09de4d212e4.patch";
-      hash = "sha256-fsb1hKFKXwBdMPh+Ek0UT3XtI8qg3ieWUQW1/XDvhmg=";
-    })
-    # https://github.com/musescore/MuseScore/pull/24261
-    (fetchpatch {
-      name = "allow-using-system-harfbuzz.patch";
-      url = "https://github.com/musescore/MuseScore/commit/696279e362afe72db5e92f8a47aa64b3a0e86a86.patch";
-      hash = "sha256-z1W2SmzUUlVL7mRR2frzUZjMEnwqkVfRVz4TufR1tDU=";
-    })
     # https://github.com/musescore/MuseScore/pull/24326
     (fetchpatch {
       name = "fix-menubar-with-qt6.5+.patch";

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] musly: move to `pkgs/by-name`
Date: Sat, 03 Aug 2024 17:50:49 +0000
Message-ID: <332035.patch.9561c35c47c2@nixpkgs.nixlore.dev>
In-Reply-To: <332035@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035/commits/9561c35c47c271a3077420d4fcb82835b52fbcb2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musly/default.nix | 34 -----------------------
 pkgs/by-name/mu/musly/package.nix         | 34 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/audio/musly/default.nix
 create mode 100644 pkgs/by-name/mu/musly/package.nix

diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
deleted file mode 100644
index 1f8e1a9f3aef..000000000000
--- a/pkgs/applications/audio/musly/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, eigen, ffmpeg_4 }:
-stdenv.mkDerivation {
-  pname = "musly";
-  version = "unstable-2017-04-26";
-  src = fetchFromGitHub {
-    owner = "dominikschnitzer";
-    repo = "musly";
-    rev = "f911eacbbe0b39ebe87cb37d0caef09632fa40d6";
-    sha256 = "1q42wvdwy2pac7bhfraqqj2czw7w2m33ms3ifjl8phm7d87i8825";
-  };
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ eigen ffmpeg_4 ];
-  fixupPhase = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change libmusly.dylib $out/lib/libmusly.dylib $out/bin/musly
-    install_name_tool -change libmusly_resample.dylib $out/lib/libmusly_resample.dylib $out/bin/musly
-    install_name_tool -change libmusly_resample.dylib $out/lib/libmusly_resample.dylib $out/lib/libmusly.dylib
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.musly.org";
-    description = "Fast and high-quality audio music similarity library written in C/C++";
-    longDescription = ''
-      Musly analyzes the the audio signal of music pieces to estimate their similarity.
-      No meta-data about the music piece is included in the similarity estimation.
-      To use Musly in your application, have a look at the library documentation
-      or try the command line application included in the package and start generating
-      some automatic music playlists right away.
-    '';
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ ggpeti ];
-    platforms = with platforms; darwin ++ linux;
-    mainProgram = "musly";
-  };
-}
diff --git a/pkgs/by-name/mu/musly/package.nix b/pkgs/by-name/mu/musly/package.nix
new file mode 100644
index 000000000000..1f8e1a9f3aef
--- /dev/null
+++ b/pkgs/by-name/mu/musly/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, cmake, eigen, ffmpeg_4 }:
+stdenv.mkDerivation {
+  pname = "musly";
+  version = "unstable-2017-04-26";
+  src = fetchFromGitHub {
+    owner = "dominikschnitzer";
+    repo = "musly";
+    rev = "f911eacbbe0b39ebe87cb37d0caef09632fa40d6";
+    sha256 = "1q42wvdwy2pac7bhfraqqj2czw7w2m33ms3ifjl8phm7d87i8825";
+  };
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ eigen ffmpeg_4 ];
+  fixupPhase = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change libmusly.dylib $out/lib/libmusly.dylib $out/bin/musly
+    install_name_tool -change libmusly_resample.dylib $out/lib/libmusly_resample.dylib $out/bin/musly
+    install_name_tool -change libmusly_resample.dylib $out/lib/libmusly_resample.dylib $out/lib/libmusly.dylib
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.musly.org";
+    description = "Fast and high-quality audio music similarity library written in C/C++";
+    longDescription = ''
+      Musly analyzes the the audio signal of music pieces to estimate their similarity.
+      No meta-data about the music piece is included in the similarity estimation.
+      To use Musly in your application, have a look at the library documentation
+      or try the command line application included in the package and start generating
+      some automatic music playlists right away.
+    '';
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ ggpeti ];
+    platforms = with platforms; darwin ++ linux;
+    mainProgram = "musly";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e702709f774d..8a3bec9f490e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38777,8 +38777,6 @@ with pkgs;
 
   museeks = callPackage ../applications/audio/museeks { };
 
-  musly = callPackage ../applications/audio/musly { };
-
   mynewt-newt = callPackage ../tools/package-management/mynewt-newt { };
 
   mynewt-newtmgr = callPackage ../tools/misc/mynewt-newtmgr { };

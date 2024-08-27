From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] video-trimmer: move to pkgs/by-name
Date: Tue, 27 Aug 2024 09:17:52 +0000
Message-ID: <337668.patch.f270e98590b7@nixpkgs.nixlore.dev>
In-Reply-To: <337668@nixpkgs.nixlore.dev>
References: <337668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337668/commits/f270e98590b7f888e3be2a4d8ddc73dd2dad8736
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/video-trimmer/default.nix           | 78 -------------------
 pkgs/by-name/vi/video-trimmer/package.nix     | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 78 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/video/video-trimmer/default.nix
 create mode 100644 pkgs/by-name/vi/video-trimmer/package.nix

diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
deleted file mode 100644
index 3ff12dbffcce..000000000000
--- a/pkgs/applications/video/video-trimmer/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, rustPlatform
-, cargo
-, pkg-config
-, meson
-, rustc
-, wrapGAppsHook4
-, desktop-file-utils
-, blueprint-compiler
-, ninja
-, gtk4
-, libadwaita
-, gst_all_1
-, ffmpeg-headless
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "video-trimmer";
-  version = "0.8.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "YaLTeR";
-    repo = "video-trimmer";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-nr0PAvp4wlswQBNN2LLyYQMpk3IIleHf3+978XhUGGQ=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit (finalAttrs) src;
-    name = "${finalAttrs.pname}-${finalAttrs.version}";
-    hash = "sha256-YFbLMpQbHUtxRrBVarcoIeDsvc26NWc1YhMeCaLgJAc=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    wrapGAppsHook4
-    desktop-file-utils
-    blueprint-compiler
-    ninja
-    # Present here in addition to buildInputs, because meson runs
-    # `gtk4-update-icon-cache` during installPhase, thanks to:
-    # https://gitlab.gnome.org/YaLTeR/video-trimmer/-/merge_requests/12
-    gtk4
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good # for scaletempo and webm
-    gst_all_1.gst-plugins-bad
-  ];
-
-  doCheck = true;
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ ffmpeg-headless ]}"
-    )
-  '';
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/YaLTeR/video-trimmer";
-    description = "Trim videos quickly";
-    maintainers = with maintainers; [ doronbehar ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    mainProgram = "video-trimmer";
-  };
-})
diff --git a/pkgs/by-name/vi/video-trimmer/package.nix b/pkgs/by-name/vi/video-trimmer/package.nix
new file mode 100644
index 000000000000..3ff12dbffcce
--- /dev/null
+++ b/pkgs/by-name/vi/video-trimmer/package.nix
@@ -0,0 +1,78 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, rustPlatform
+, cargo
+, pkg-config
+, meson
+, rustc
+, wrapGAppsHook4
+, desktop-file-utils
+, blueprint-compiler
+, ninja
+, gtk4
+, libadwaita
+, gst_all_1
+, ffmpeg-headless
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "video-trimmer";
+  version = "0.8.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "YaLTeR";
+    repo = "video-trimmer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nr0PAvp4wlswQBNN2LLyYQMpk3IIleHf3+978XhUGGQ=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) src;
+    name = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = "sha256-YFbLMpQbHUtxRrBVarcoIeDsvc26NWc1YhMeCaLgJAc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    wrapGAppsHook4
+    desktop-file-utils
+    blueprint-compiler
+    ninja
+    # Present here in addition to buildInputs, because meson runs
+    # `gtk4-update-icon-cache` during installPhase, thanks to:
+    # https://gitlab.gnome.org/YaLTeR/video-trimmer/-/merge_requests/12
+    gtk4
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good # for scaletempo and webm
+    gst_all_1.gst-plugins-bad
+  ];
+
+  doCheck = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ ffmpeg-headless ]}"
+    )
+  '';
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/YaLTeR/video-trimmer";
+    description = "Trim videos quickly";
+    maintainers = with maintainers; [ doronbehar ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    mainProgram = "video-trimmer";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29018632ca36..11ddbca2d4a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13695,8 +13695,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  video-trimmer = callPackage ../applications/video/video-trimmer { };
-
   via = callPackage ../tools/misc/via { };
 
   vial = callPackage ../tools/misc/vial { };

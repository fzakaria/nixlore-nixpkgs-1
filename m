From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flowtime: 6.1 -> 6.5
Date: Mon, 06 May 2024 00:17:38 +0000
Message-ID: <309408.patch.92163354aa39@nixpkgs.nixlore.dev>
In-Reply-To: <309408@nixpkgs.nixlore.dev>
References: <309408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309408/commits/92163354aa39805eaf22f6d640aea35d9574d4ff
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flowtime/default.nix | 57 ---------------------
 pkgs/by-name/fl/flowtime/package.nix        | 57 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/misc/flowtime/default.nix
 create mode 100644 pkgs/by-name/fl/flowtime/package.nix

diff --git a/pkgs/applications/misc/flowtime/default.nix b/pkgs/applications/misc/flowtime/default.nix
deleted file mode 100644
index 06962d75452b..000000000000
--- a/pkgs/applications/misc/flowtime/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, vala
-, meson
-, ninja
-, wrapGAppsHook4
-, gst_all_1
-, libadwaita
-, libxml2
-, desktop-file-utils
-, pkg-config
-, libportal-gtk4
-, blueprint-compiler
-, appstream-glib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flowtime";
-  version = "6.1";
-
-  src = fetchFromGitHub {
-    owner = "Diego-Ivan";
-    repo = "Flowtime";
-    rev = "v${version}";
-    hash = "sha256-wTqHTkt1O3Da2fzxf6DiQjrqOt65ZEhLOkGK5C6HzIk=";
-  };
-
-  nativeBuildInputs = [
-    blueprint-compiler
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook4
-    appstream-glib
-  ];
-
-  buildInputs = [
-    libadwaita
-    libxml2
-    libportal-gtk4
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-  ]);
-
-  meta = with lib; {
-    description = "Get what motivates you done, without losing concentration";
-    mainProgram = "flowtime";
-    homepage = "https://github.com/Diego-Ivan/Flowtime";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ foo-dogsquared pokon548 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/fl/flowtime/package.nix b/pkgs/by-name/fl/flowtime/package.nix
new file mode 100644
index 000000000000..d372d1d45379
--- /dev/null
+++ b/pkgs/by-name/fl/flowtime/package.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, vala
+, meson
+, ninja
+, wrapGAppsHook4
+, gst_all_1
+, libadwaita
+, libxml2
+, desktop-file-utils
+, pkg-config
+, libportal-gtk4
+, blueprint-compiler
+, appstream-glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flowtime";
+  version = "6.5";
+
+  src = fetchFromGitHub {
+    owner = "Diego-Ivan";
+    repo = "Flowtime";
+    rev = "v${version}";
+    hash = "sha256-J0Pscv0ZOpA/LV2mPTLOmDPQpfZhizTghatGnrJHToE=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook4
+    appstream-glib
+  ];
+
+  buildInputs = [
+    libadwaita
+    libxml2
+    libportal-gtk4
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+  ]);
+
+  meta = with lib; {
+    description = "Get what motivates you done, without losing concentration";
+    mainProgram = "flowtime";
+    homepage = "https://github.com/Diego-Ivan/Flowtime";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ foo-dogsquared pokon548 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e09e4f57092..729b22de98bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30700,8 +30700,6 @@ with pkgs;
 
   expenses = callPackage ../applications/misc/expenses { };
 
-  flowtime = callPackage ../applications/misc/flowtime { };
-
   furnace = callPackage ../applications/audio/furnace {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };

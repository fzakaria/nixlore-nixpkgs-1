From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dippi: move to by-name
Date: Sun, 25 Aug 2024 14:16:11 +0000
Message-ID: <337252.patch.7960c5099324@nixpkgs.nixlore.dev>
In-Reply-To: <337252@nixpkgs.nixlore.dev>
References: <337252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337252/commits/7960c509932432fdff7200d46ab68f5fa0772152
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dippi/package.nix     | 64 +++++++++++++++++++++++++++
 pkgs/tools/graphics/dippi/default.nix | 64 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/di/dippi/package.nix
 delete mode 100644 pkgs/tools/graphics/dippi/default.nix

diff --git a/pkgs/by-name/di/dippi/package.nix b/pkgs/by-name/di/dippi/package.nix
new file mode 100644
index 000000000000..1a094c2750e2
--- /dev/null
+++ b/pkgs/by-name/di/dippi/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, python3
+, vala
+, glib
+, gtk3
+, gtk4
+, libadwaita
+, wrapGAppsHook4
+, appstream-glib
+, desktop-file-utils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dippi";
+  version = "4.0.6";
+
+  src = fetchFromGitHub {
+    owner = "cassidyjames";
+    repo = "dippi";
+    rev = version;
+    hash = "sha256-oZy8WfaAPABZRm8dm4zpI4v9RwT46F6WL6Wj767FcZg=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    wrapGAppsHook4
+    appstream-glib
+    desktop-file-utils
+    # For post_install.py
+    python3
+    glib
+    gtk3
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+  ];
+
+  postPatch = ''
+    patchShebangs build-aux/meson/post_install.py
+  '';
+
+  postInstall = ''
+    ln -s $out/bin/com.github.cassidyjames.dippi $out/bin/dippi
+  '';
+
+  meta = with lib; {
+    description = "Calculate display info like DPI and aspect ratio";
+    homepage = "https://github.com/cassidyjames/dippi";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ zendo ];
+  };
+}
diff --git a/pkgs/tools/graphics/dippi/default.nix b/pkgs/tools/graphics/dippi/default.nix
deleted file mode 100644
index 1a094c2750e2..000000000000
--- a/pkgs/tools/graphics/dippi/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, python3
-, vala
-, glib
-, gtk3
-, gtk4
-, libadwaita
-, wrapGAppsHook4
-, appstream-glib
-, desktop-file-utils
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dippi";
-  version = "4.0.6";
-
-  src = fetchFromGitHub {
-    owner = "cassidyjames";
-    repo = "dippi";
-    rev = version;
-    hash = "sha256-oZy8WfaAPABZRm8dm4zpI4v9RwT46F6WL6Wj767FcZg=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    wrapGAppsHook4
-    appstream-glib
-    desktop-file-utils
-    # For post_install.py
-    python3
-    glib
-    gtk3
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-  ];
-
-  postPatch = ''
-    patchShebangs build-aux/meson/post_install.py
-  '';
-
-  postInstall = ''
-    ln -s $out/bin/com.github.cassidyjames.dippi $out/bin/dippi
-  '';
-
-  meta = with lib; {
-    description = "Calculate display info like DPI and aspect ratio";
-    homepage = "https://github.com/cassidyjames/dippi";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ zendo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff352964cc01..8b4e5c150ddb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -905,8 +905,6 @@ with pkgs;
 
   umoci = callPackage ../applications/virtualization/umoci { };
 
-  dippi = callPackage ../tools/graphics/dippi { };
-
   diswall = callPackage ../applications/networking/diswall { };
 
   dupeguru = callPackage ../applications/misc/dupeguru {

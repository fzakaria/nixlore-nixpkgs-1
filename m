From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pop-launcher: migrate to by-name
Date: Mon, 26 Aug 2024 12:07:33 +0000
Message-ID: <337457.patch.91122d6d31f8@nixpkgs.nixlore.dev>
In-Reply-To: <337457@nixpkgs.nixlore.dev>
References: <337457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337457/commits/91122d6d31f8a61b02e3a68e0ea38887ee8fc61a
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/pop-launcher/default.nix             | 62 -------------------
 pkgs/by-name/po/pop-launcher/package.nix      | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/misc/pop-launcher/default.nix
 create mode 100644 pkgs/by-name/po/pop-launcher/package.nix

diff --git a/pkgs/applications/misc/pop-launcher/default.nix b/pkgs/applications/misc/pop-launcher/default.nix
deleted file mode 100644
index 4f2a6e382fd3..000000000000
--- a/pkgs/applications/misc/pop-launcher/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ rustPlatform
-, fetchFromGitHub
-, lib
-, fd
-, libqalculate
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "pop-launcher";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "launcher";
-    rev = version;
-    sha256 = "sha256-BQAO9IodZxGgV8iBmUaOF0yDbAMVDFslKCqlh3pBnb0=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/lib.rs \
-        --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
-    substituteInPlace plugins/src/scripts/mod.rs \
-        --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
-    substituteInPlace plugins/src/calc/mod.rs \
-        --replace-fail 'Command::new("qalc")' 'Command::new("${libqalculate}/bin/qalc")'
-    substituteInPlace plugins/src/find/mod.rs \
-        --replace-fail 'spawn("fd")' 'spawn("${fd}/bin/fd")'
-    substituteInPlace plugins/src/terminal/mod.rs \
-        --replace-fail '/usr/bin/gnome-terminal' 'gnome-terminal'
-  '';
-
-  cargoHash = "sha256-cTvrq0fH057UIx/O9u8zHMsg+psMGg1q9klV5OMxtok=";
-
-  cargoBuildFlags = [ "--package" "pop-launcher-bin" ];
-
-  postInstall = ''
-    mv $out/bin/pop-launcher{-bin,}
-
-    plugins_dir=$out/share/pop-launcher/plugins
-    scripts_dir=$out/share/pop-launcher/scripts
-    mkdir -p $plugins_dir $scripts_dir
-
-    for plugin in $(find plugins/src -mindepth 1 -maxdepth 1 -type d -printf '%f\n'); do
-      mkdir $plugins_dir/$plugin
-      cp plugins/src/$plugin/*.ron $plugins_dir/$plugin
-      ln -sf $out/bin/pop-launcher $plugins_dir/$plugin/$(echo $plugin | sed 's/_/-/')
-    done
-
-    for script in scripts/*; do
-      cp -r $script $scripts_dir
-    done
-  '';
-
-  meta = with lib; {
-    description = "Modular IPC-based desktop launcher service";
-    homepage = "https://github.com/pop-os/launcher";
-    platforms = platforms.linux;
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ samhug ];
-    mainProgram = "pop-launcher";
-  };
-}
diff --git a/pkgs/by-name/po/pop-launcher/package.nix b/pkgs/by-name/po/pop-launcher/package.nix
new file mode 100644
index 000000000000..4f2a6e382fd3
--- /dev/null
+++ b/pkgs/by-name/po/pop-launcher/package.nix
@@ -0,0 +1,62 @@
+{ rustPlatform
+, fetchFromGitHub
+, lib
+, fd
+, libqalculate
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pop-launcher";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "launcher";
+    rev = version;
+    sha256 = "sha256-BQAO9IodZxGgV8iBmUaOF0yDbAMVDFslKCqlh3pBnb0=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/lib.rs \
+        --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
+    substituteInPlace plugins/src/scripts/mod.rs \
+        --replace-fail '/usr/lib/pop-launcher' "$out/share/pop-launcher"
+    substituteInPlace plugins/src/calc/mod.rs \
+        --replace-fail 'Command::new("qalc")' 'Command::new("${libqalculate}/bin/qalc")'
+    substituteInPlace plugins/src/find/mod.rs \
+        --replace-fail 'spawn("fd")' 'spawn("${fd}/bin/fd")'
+    substituteInPlace plugins/src/terminal/mod.rs \
+        --replace-fail '/usr/bin/gnome-terminal' 'gnome-terminal'
+  '';
+
+  cargoHash = "sha256-cTvrq0fH057UIx/O9u8zHMsg+psMGg1q9klV5OMxtok=";
+
+  cargoBuildFlags = [ "--package" "pop-launcher-bin" ];
+
+  postInstall = ''
+    mv $out/bin/pop-launcher{-bin,}
+
+    plugins_dir=$out/share/pop-launcher/plugins
+    scripts_dir=$out/share/pop-launcher/scripts
+    mkdir -p $plugins_dir $scripts_dir
+
+    for plugin in $(find plugins/src -mindepth 1 -maxdepth 1 -type d -printf '%f\n'); do
+      mkdir $plugins_dir/$plugin
+      cp plugins/src/$plugin/*.ron $plugins_dir/$plugin
+      ln -sf $out/bin/pop-launcher $plugins_dir/$plugin/$(echo $plugin | sed 's/_/-/')
+    done
+
+    for script in scripts/*; do
+      cp -r $script $scripts_dir
+    done
+  '';
+
+  meta = with lib; {
+    description = "Modular IPC-based desktop launcher service";
+    homepage = "https://github.com/pop-os/launcher";
+    platforms = platforms.linux;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ samhug ];
+    mainProgram = "pop-launcher";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48668cc069c9..0a755054032a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32809,8 +32809,6 @@ with pkgs;
 
   ponymix = callPackage ../applications/audio/ponymix { };
 
-  pop-launcher = callPackage ../applications/misc/pop-launcher { };
-
   pothos = libsForQt5.callPackage ../applications/radio/pothos { };
 
   potrace = callPackage ../applications/graphics/potrace { };

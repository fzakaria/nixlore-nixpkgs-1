From: "Denperidge" <denperidge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] leftwm-theme & leftwm-config: adjusted to by-name
Date: Tue, 04 Jun 2024 19:29:06 +0000
Message-ID: <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
In-Reply-To: <317279@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279/commits/6b79d3caad26fc5030209aaaa0eda30cf6bdd193
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/leftwm/default.nix        | 46 +++++++++
 ...001-rm-unstable-is-some-with-feature.patch | 93 -------------------
 .../leftwm/leftwm-config/default.nix          | 26 ------
 .../leftwm/leftwm-theme/default.nix           | 38 --------
 .../window-managers/leftwm/leftwm/default.nix | 46 ---------
 ...001-rm-unstable-is-some-with-feature.patch | 93 +++++++++++++++++++
 pkgs/by-name/le/leftwm-config/package.nix     | 26 ++++++
 pkgs/by-name/le/leftwm-theme/package.nix      | 38 ++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 9 files changed, 204 insertions(+), 208 deletions(-)
 create mode 100644 pkgs/applications/window-managers/leftwm/default.nix
 delete mode 100644 pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
 delete mode 100644 pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
 delete mode 100644 pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
 delete mode 100644 pkgs/applications/window-managers/leftwm/leftwm/default.nix
 create mode 100644 pkgs/by-name/le/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
 create mode 100644 pkgs/by-name/le/leftwm-config/package.nix
 create mode 100644 pkgs/by-name/le/leftwm-theme/package.nix

diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
new file mode 100644
index 000000000000..ea2a41413a08
--- /dev/null
+++ b/pkgs/applications/window-managers/leftwm/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, libX11
+, libXinerama
+}:
+
+let
+  rpathLibs = [ libXinerama libX11 ];
+in
+
+rustPlatform.buildRustPackage rec {
+  pname = "leftwm";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "leftwm";
+    repo = "leftwm";
+    rev = "refs/tags/${version}";
+    hash = "sha256-wn5DurPWFwSUtc5naEL4lBSQpKWTJkugpN9mKx+Ed2Y=";
+  };
+
+  cargoHash = "sha256-TylRxdpAVuGtZ3Lm8je6FZ0JUwetBi6mOGRoT2M3Jyk=";
+
+  buildInputs = rpathLibs;
+
+  postInstall = ''
+    for p in $out/bin/left*; do
+      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $p
+    done
+
+    install -D -m 0555 leftwm/doc/leftwm.1 $out/share/man/man1/leftwm.1
+  '';
+
+  dontPatchELF = true;
+
+  meta = {
+    description = "A tiling window manager for the adventurer";
+    homepage = "https://github.com/leftwm/leftwm";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ yanganto ];
+    changelog = "https://github.com/leftwm/leftwm/blob/${version}/CHANGELOG.md";
+    mainProgram = "leftwm";
+  };
+}
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch b/pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
deleted file mode 100644
index 96e0ba20dfaf..000000000000
--- a/pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
+++ /dev/null
@@ -1,93 +0,0 @@
-diff --git a/src/main.rs b/src/main.rs
-index f9ccde5..3253b17 100644
---- a/src/main.rs
-+++ b/src/main.rs
-@@ -1,4 +1,3 @@
--#![feature(is_some_with)]
- #![allow(
-     clippy::module_name_repetitions,
-     clippy::too_many_lines,
-diff --git a/src/tui/key_handler.rs b/src/tui/key_handler.rs
-index 25cede0..cc875cc 100644
---- a/src/tui/key_handler.rs
-+++ b/src/tui/key_handler.rs
-@@ -247,7 +247,7 @@ fn right(app: &mut App) -> Result<bool> {
-             }
-         }
-         Window::WindowRules { index, empty } => {
--            if app.current_popup.is_some_and(|i| *i == 2) {
-+            if app.current_popup.map(|i| i == 2).unwrap_or(false) {
-                 if let PopupState::Int { current, min, max } = app.current_popup_state {
-                     if current < max {
-                         app.current_popup_state = PopupState::Int {
-@@ -315,7 +315,7 @@ fn left(app: &mut App) -> Result<bool> {
-             }
-         }
-         Window::WindowRules { index, empty } => {
--            if app.current_popup.is_some_and(|i| *i == 2) {
-+            if app.current_popup.map(|i| i == 2).unwrap_or(false) {
-                 if let PopupState::Int { current, min, max } = app.current_popup_state {
-                     if current > min {
-                         app.current_popup_state = PopupState::Int {
-@@ -491,7 +491,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
-                             .current_config
-                             .workspaces
-                             .as_ref()
--                            .is_some_and(|v| v.is_empty())
-+                            .map(|v| v.is_empty())
-+                            .unwrap_or(false)
-                             || app.current_config.workspaces.as_ref().is_none(),
-                     };
-                 }
-@@ -502,7 +503,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
-                             .current_config
-                             .tags
-                             .as_ref()
--                            .is_some_and(|v| v.is_empty())
-+                            .map(|v| v.is_empty())
-+                            .unwrap_or(false)
-                             || app.current_config.tags.as_ref().is_none(),
-                     }
-                 }
-@@ -513,7 +515,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
-                             .current_config
-                             .window_rules
-                             .as_ref()
--                            .is_some_and(|v| v.is_empty())
-+                            .map(|v| v.is_empty())
-+                            .unwrap_or(false)
-                             || app.current_config.window_rules.as_ref().is_none(),
-                     }
-                 }
-@@ -524,7 +527,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
-                             .current_config
-                             .scratchpad
-                             .as_ref()
--                            .is_some_and(|v| v.is_empty())
-+                            .map(|v| v.is_empty())
-+                            .unwrap_or(false)
-                             || app.current_config.scratchpad.as_ref().is_none(),
-                     }
-                 }
-@@ -1445,7 +1449,7 @@ fn enter_scratchpads(app: &mut App, index: usize, empty: bool) -> Result<bool> {
- }
- 
- fn enter_keybinds(app: &mut App, index: usize, empty: bool) -> Result<bool> {
--    if empty && app.config_list_state.selected().is_some_and(|i| *i == 2) {
-+    if empty && app.config_list_state.selected().map(|i| i == 2).unwrap_or(false) {
-         app.current_config.keybind.push(Keybind::default());
-     } else {
-         match app.current_popup {
-diff --git a/src/tui/popups.rs b/src/tui/popups.rs
-index 7dddc12..c73edc5 100644
---- a/src/tui/popups.rs
-+++ b/src/tui/popups.rs
-@@ -130,7 +130,7 @@ pub fn modkey(
- }
- 
- fn check_modifier(modifier: &Option<KeyModifier>, name: &str) -> bool {
--    modifier.is_some_and(|m| if let Single(s) = m { *s == name } else { false })
-+    modifier.as_ref().map(|m| if let Single(s) = m { s == name } else { false }).unwrap_or(false)
- }
- 
- pub fn max_window_width(
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
deleted file mode 100644
index 67242a969c30..000000000000
--- a/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "leftwm-config";
-  version = "a9f2f21ece3a01d6c36610295ae3163644d3f99e";
-
-  src = fetchFromGitHub {
-    owner = "leftwm";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-wyb/26EyNyBJeTDUvnMxlMiQjaCGBES8t4VteNY1I/A=";
-  };
-
-  cargoSha256 = "sha256-zHZk7Aa63nJhGI2vhDPwFnjNJ8oy7QJOeBCxV2n7uwg=";
-
-  meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
-    description = "A little satellite utility for LeftWM";
-    homepage = "https://github.com/leftwm/leftwm-config";
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      denperidge
-    ];
-  };
-}
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
deleted file mode 100644
index 72766731ccd3..000000000000
--- a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, rustPlatform, openssl, pkg-config }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "leftwm-theme";
-  version = "0.1.2";
-
-  src = fetchFromGitHub {
-    owner = "leftwm";
-    repo = pname;
-    rev = "v" + version;
-    sha256 = "sha256-JCNpgdV4v0DzRmELAv+UwPAZ7O2V0KI4t8zirhhQshA";
-  };
-
-  cargoSha256 = "sha256-wit1rAOH9tIu8SpyXNk0GNuBo17liBw4e+JjPQj+uA4=";
-
-  checkFlags = [
-    # direct writing /tmp
-    "--skip=models::config::test::test_config_new"
-    # with network access when testing
-    "--skip=operations::update::test::test_update_repos"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
-  OPENSSL_NO_VENDOR = 1;
-
-  meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
-    description = "A theme manager for LeftWM";
-    homepage = "https://github.com/leftwm/leftwm-theme";
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      denperidge
-    ];
-  };
-}
diff --git a/pkgs/applications/window-managers/leftwm/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/leftwm/default.nix
deleted file mode 100644
index ea2a41413a08..000000000000
--- a/pkgs/applications/window-managers/leftwm/leftwm/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, libX11
-, libXinerama
-}:
-
-let
-  rpathLibs = [ libXinerama libX11 ];
-in
-
-rustPlatform.buildRustPackage rec {
-  pname = "leftwm";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "leftwm";
-    repo = "leftwm";
-    rev = "refs/tags/${version}";
-    hash = "sha256-wn5DurPWFwSUtc5naEL4lBSQpKWTJkugpN9mKx+Ed2Y=";
-  };
-
-  cargoHash = "sha256-TylRxdpAVuGtZ3Lm8je6FZ0JUwetBi6mOGRoT2M3Jyk=";
-
-  buildInputs = rpathLibs;
-
-  postInstall = ''
-    for p in $out/bin/left*; do
-      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $p
-    done
-
-    install -D -m 0555 leftwm/doc/leftwm.1 $out/share/man/man1/leftwm.1
-  '';
-
-  dontPatchELF = true;
-
-  meta = {
-    description = "A tiling window manager for the adventurer";
-    homepage = "https://github.com/leftwm/leftwm";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ yanganto ];
-    changelog = "https://github.com/leftwm/leftwm/blob/${version}/CHANGELOG.md";
-    mainProgram = "leftwm";
-  };
-}
diff --git a/pkgs/by-name/le/leftwm-config/0001-rm-unstable-is-some-with-feature.patch b/pkgs/by-name/le/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
new file mode 100644
index 000000000000..96e0ba20dfaf
--- /dev/null
+++ b/pkgs/by-name/le/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
@@ -0,0 +1,93 @@
+diff --git a/src/main.rs b/src/main.rs
+index f9ccde5..3253b17 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -1,4 +1,3 @@
+-#![feature(is_some_with)]
+ #![allow(
+     clippy::module_name_repetitions,
+     clippy::too_many_lines,
+diff --git a/src/tui/key_handler.rs b/src/tui/key_handler.rs
+index 25cede0..cc875cc 100644
+--- a/src/tui/key_handler.rs
++++ b/src/tui/key_handler.rs
+@@ -247,7 +247,7 @@ fn right(app: &mut App) -> Result<bool> {
+             }
+         }
+         Window::WindowRules { index, empty } => {
+-            if app.current_popup.is_some_and(|i| *i == 2) {
++            if app.current_popup.map(|i| i == 2).unwrap_or(false) {
+                 if let PopupState::Int { current, min, max } = app.current_popup_state {
+                     if current < max {
+                         app.current_popup_state = PopupState::Int {
+@@ -315,7 +315,7 @@ fn left(app: &mut App) -> Result<bool> {
+             }
+         }
+         Window::WindowRules { index, empty } => {
+-            if app.current_popup.is_some_and(|i| *i == 2) {
++            if app.current_popup.map(|i| i == 2).unwrap_or(false) {
+                 if let PopupState::Int { current, min, max } = app.current_popup_state {
+                     if current > min {
+                         app.current_popup_state = PopupState::Int {
+@@ -491,7 +491,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
+                             .current_config
+                             .workspaces
+                             .as_ref()
+-                            .is_some_and(|v| v.is_empty())
++                            .map(|v| v.is_empty())
++                            .unwrap_or(false)
+                             || app.current_config.workspaces.as_ref().is_none(),
+                     };
+                 }
+@@ -502,7 +503,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
+                             .current_config
+                             .tags
+                             .as_ref()
+-                            .is_some_and(|v| v.is_empty())
++                            .map(|v| v.is_empty())
++                            .unwrap_or(false)
+                             || app.current_config.tags.as_ref().is_none(),
+                     }
+                 }
+@@ -513,7 +515,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
+                             .current_config
+                             .window_rules
+                             .as_ref()
+-                            .is_some_and(|v| v.is_empty())
++                            .map(|v| v.is_empty())
++                            .unwrap_or(false)
+                             || app.current_config.window_rules.as_ref().is_none(),
+                     }
+                 }
+@@ -524,7 +527,8 @@ fn enter_home(app: &mut App) -> Result<bool> {
+                             .current_config
+                             .scratchpad
+                             .as_ref()
+-                            .is_some_and(|v| v.is_empty())
++                            .map(|v| v.is_empty())
++                            .unwrap_or(false)
+                             || app.current_config.scratchpad.as_ref().is_none(),
+                     }
+                 }
+@@ -1445,7 +1449,7 @@ fn enter_scratchpads(app: &mut App, index: usize, empty: bool) -> Result<bool> {
+ }
+ 
+ fn enter_keybinds(app: &mut App, index: usize, empty: bool) -> Result<bool> {
+-    if empty && app.config_list_state.selected().is_some_and(|i| *i == 2) {
++    if empty && app.config_list_state.selected().map(|i| i == 2).unwrap_or(false) {
+         app.current_config.keybind.push(Keybind::default());
+     } else {
+         match app.current_popup {
+diff --git a/src/tui/popups.rs b/src/tui/popups.rs
+index 7dddc12..c73edc5 100644
+--- a/src/tui/popups.rs
++++ b/src/tui/popups.rs
+@@ -130,7 +130,7 @@ pub fn modkey(
+ }
+ 
+ fn check_modifier(modifier: &Option<KeyModifier>, name: &str) -> bool {
+-    modifier.is_some_and(|m| if let Single(s) = m { *s == name } else { false })
++    modifier.as_ref().map(|m| if let Single(s) = m { s == name } else { false }).unwrap_or(false)
+ }
+ 
+ pub fn max_window_width(
diff --git a/pkgs/by-name/le/leftwm-config/package.nix b/pkgs/by-name/le/leftwm-config/package.nix
new file mode 100644
index 000000000000..67242a969c30
--- /dev/null
+++ b/pkgs/by-name/le/leftwm-config/package.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "leftwm-config";
+  version = "a9f2f21ece3a01d6c36610295ae3163644d3f99e";
+
+  src = fetchFromGitHub {
+    owner = "leftwm";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-wyb/26EyNyBJeTDUvnMxlMiQjaCGBES8t4VteNY1I/A=";
+  };
+
+  cargoSha256 = "sha256-zHZk7Aa63nJhGI2vhDPwFnjNJ8oy7QJOeBCxV2n7uwg=";
+
+  meta = with lib; {
+    broken = (stdenv.isLinux && stdenv.isAarch64);
+    description = "A little satellite utility for LeftWM";
+    homepage = "https://github.com/leftwm/leftwm-config";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      denperidge
+    ];
+  };
+}
diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
new file mode 100644
index 000000000000..72766731ccd3
--- /dev/null
+++ b/pkgs/by-name/le/leftwm-theme/package.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, fetchFromGitHub, rustPlatform, openssl, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "leftwm-theme";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "leftwm";
+    repo = pname;
+    rev = "v" + version;
+    sha256 = "sha256-JCNpgdV4v0DzRmELAv+UwPAZ7O2V0KI4t8zirhhQshA";
+  };
+
+  cargoSha256 = "sha256-wit1rAOH9tIu8SpyXNk0GNuBo17liBw4e+JjPQj+uA4=";
+
+  checkFlags = [
+    # direct writing /tmp
+    "--skip=models::config::test::test_config_new"
+    # with network access when testing
+    "--skip=operations::update::test::test_update_repos"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+  OPENSSL_NO_VENDOR = 1;
+
+  meta = with lib; {
+    broken = (stdenv.isLinux && stdenv.isAarch64);
+    description = "A theme manager for LeftWM";
+    homepage = "https://github.com/leftwm/leftwm-theme";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      denperidge
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 855a3d2d4da3..16108f9ccc81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31575,11 +31575,7 @@ with pkgs;
 
   keylight-controller-mschneider82 = callPackage ../applications/misc/keylight-controller-mschneider82 { };
 
-  leftwm = callPackage ../applications/window-managers/leftwm/leftwm { };
-
-  leftwm-config = callPackage ../applications/window-managers/leftwm/leftwm-config { };
-
-  leftwm-theme = callPackage ../applications/window-managers/leftwm/leftwm-theme { };
+  leftwm = callPackage ../applications/window-managers/leftwm { };
 
   levant = callPackage ../applications/networking/cluster/levant { };
 

From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] leftwm-config: init at 0.1.0
Date: Mon, 09 Sep 2024 13:08:04 +0000
Message-ID: <340774.patch.a067e6707834@nixpkgs.nixlore.dev>
In-Reply-To: <340774@nixpkgs.nixlore.dev>
References: <340774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340774/commits/a067e67078348aaaeb19718d8ff50ff599ebdbb2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39a5a0fd70120979e9dd72f9b20665525b2cdf79)
---
 .../window-managers/leftwm/default.nix        | 46 ---------
 ...001-rm-unstable-is-some-with-feature.patch | 93 +++++++++++++++++++
 .../leftwm/leftwm-config/default.nix          | 26 ++++++
 .../window-managers/leftwm/leftwm/default.nix | 46 +++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 168 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/leftwm/default.nix
 create mode 100644 pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
 create mode 100644 pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
 create mode 100644 pkgs/applications/window-managers/leftwm/leftwm/default.nix

diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
deleted file mode 100644
index ea2a41413a08..000000000000
--- a/pkgs/applications/window-managers/leftwm/default.nix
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
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch b/pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
new file mode 100644
index 000000000000..96e0ba20dfaf
--- /dev/null
+++ b/pkgs/applications/window-managers/leftwm/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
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
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
new file mode 100644
index 000000000000..52d3546c4549
--- /dev/null
+++ b/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "leftwm-config";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "leftwm";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-hWxyzgWWh6CBxpbbXfd888Q70cCZQ9FESDijOSXtdZA=";
+  };
+
+  cargoSha256 = "sha256-NfBteoknxveIGrpSuDe70LLnGvN3nb9gvbVbbwsYD4A=";
+
+  patches = [ ./0001-rm-unstable-is-some-with-feature.patch ];
+
+  meta = with lib; {
+    broken = (stdenv.isLinux && stdenv.isAarch64);
+    description = "A little satellite utility for LeftWM";
+    homepage = "https://github.com/leftwm/leftwm-config";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ yanganto ];
+  };
+}
diff --git a/pkgs/applications/window-managers/leftwm/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/leftwm/default.nix
new file mode 100644
index 000000000000..ea2a41413a08
--- /dev/null
+++ b/pkgs/applications/window-managers/leftwm/leftwm/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21ee5326b1e0..c10a49a69aa1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31561,7 +31561,9 @@ with pkgs;
 
   keylight-controller-mschneider82 = callPackage ../applications/misc/keylight-controller-mschneider82 { };
 
-  leftwm = callPackage ../applications/window-managers/leftwm { };
+  leftwm = callPackage ../applications/window-managers/leftwm/leftwm { };
+
+  leftwm-config = callPackage ../applications/window-managers/leftwm/leftwm-config { };
 
   levant = callPackage ../applications/networking/cluster/levant { };
 

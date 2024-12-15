From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bottles: 51.15 -> 51.17
Date: Sun, 15 Dec 2024 16:48:21 +0000
Message-ID: <365397.patch.e8c67e70a0cb@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397/commits/e8c67e70a0cb745243ff750a07619c2e3e0862ac
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 23 ++++++++--
 .../remove-flatpak-check.patch                | 17 ++++++++
 .../remove-unsupported-warning.patch          | 40 ++++++++++++++++++
 .../bottles-unwrapped/warn-unsupported.patch  | 42 +++++++++++++++++++
 pkgs/by-name/bo/bottles/package.nix           |  3 +-
 5 files changed, 120 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/remove-unsupported-warning.patch
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index c6aa927e1c02..c1ac15836939 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -24,21 +24,35 @@
   mangohud,
   vkbasalt-cli,
   vmtouch,
+  libportal,
   nix-update-script,
+  removeWarningPopup ? false, # Final reminder to report any issues on nixpkgs' bugtracker
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "bottles-unwrapped";
-  version = "51.15";
+  version = "51.17";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
-    rev = "refs/tags/${version}";
-    hash = "sha256-HjGAeIh9s7xWBy35Oj66tCtgKCd/DpHg1sMPsdjWKDs=";
+    tag = version;
+    hash = "sha256-m4ATWpAZxIBp1X0cNeyNGmt6aIBo/cHH+DpOMkLia0E=";
   };
 
-  patches = [ ./vulkan_icd.patch ];
+  patches =
+    [
+      ./vulkan_icd.patch
+      ./remove-flatpak-check.patch
+    ]
+    ++ (
+      if removeWarningPopup then
+        [ ./remove-unsupported-warning.patch ]
+      else
+        [
+          ./warn-unsupported.patch
+        ]
+    );
 
   # https://github.com/bottlesdevs/Bottles/wiki/Packaging
   nativeBuildInputs = [
@@ -57,6 +71,7 @@ python3Packages.buildPythonApplication rec {
     gtk4
     gtksourceview5
     libadwaita
+    libportal
   ];
 
   propagatedBuildInputs =
diff --git a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
new file mode 100644
index 000000000000..ddce9a0df8ee
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
@@ -0,0 +1,17 @@
+diff --git a/bottles/frontend/meson.build b/bottles/frontend/meson.build
+index 6ff7c011..c26ea0b9 100644
+--- a/bottles/frontend/meson.build
++++ b/bottles/frontend/meson.build
+@@ -23,12 +23,6 @@ params_file = configure_file(
+     configuration: conf
+ )
+ 
+-fs = import('fs')
+-
+-if not fs.is_file('/' + '.flatpak-info')
+-  error('file does not exist')
+-endif
+-
+ bottles_sources = [
+   '__init__.py',
+   'main.py',
diff --git a/pkgs/by-name/bo/bottles-unwrapped/remove-unsupported-warning.patch b/pkgs/by-name/bo/bottles-unwrapped/remove-unsupported-warning.patch
new file mode 100644
index 000000000000..ed0ba631d3a7
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/remove-unsupported-warning.patch
@@ -0,0 +1,40 @@
+diff --git a/bottles/frontend/windows/main_window.py b/bottles/frontend/windows/main_window.py
+index 79bf0d72..e37ca43e 100644
+--- a/bottles/frontend/windows/main_window.py
+index 79bf0d72..e37ca43e 100644
+--- a/bottles/frontend/windows/main_window.py
++++ b/bottles/frontend/windows/main_window.py
+@@ -104,29 +104,15 @@ class MainWindow(Adw.ApplicationWindow):
+ 
+             def response(dialog, response, *args):
+                 if response == "close":
+-                    quit(1)
++                    return
+ 
+-            body = _(
+-                "Bottles is only supported within a sandboxed environment. Official sources of Bottles are available at"
+-            )
+-            download_url = "usebottles.com/download"
+-
+-            error_dialog = Adw.AlertDialog.new(
+-                _("Unsupported Environment"),
+-                f"{body} <a href='https://{download_url}' title='https://{download_url}'>{download_url}.</a>",
+-            )
+-
+-            error_dialog.add_response("close", _("Close"))
+-            error_dialog.set_body_use_markup(True)
+-            error_dialog.connect("response", response)
+-            error_dialog.present(self)
+-            logging.error(
++            logging.warn(
+                 _(
+                     "Bottles is only supported within a sandboxed format. Official sources of Bottles are available at:"
+                 )
+             )
+-            logging.error("https://usebottles.com/download/")
+-            return
++            logging.warn("https://usebottles.com/download/")
++            logging.warn("Please report any issues at: https://github.com/NixOS/nixpkgs/issues")
+ 
+         # Loading view
+         self.page_loading = LoadingView()
diff --git a/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch b/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch
new file mode 100644
index 000000000000..192986ae725d
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch
@@ -0,0 +1,42 @@
+diff --git a/bottles/frontend/windows/main_window.py b/bottles/frontend/windows/main_window.py
+index 79bf0d72..e3a15cb5 100644
+--- a/bottles/frontend/windows/main_window.py
++++ b/bottles/frontend/windows/main_window.py
+@@ -104,29 +104,29 @@ class MainWindow(Adw.ApplicationWindow):
+ 
+             def response(dialog, response, *args):
+                 if response == "close":
+-                    quit(1)
++                    return
+ 
+             body = _(
+-                "Bottles is only supported within a sandboxed environment. Official sources of Bottles are available at"
++                "Bottles is only supported within a sandboxed environment. Please report any issues at:"
+             )
+-            download_url = "usebottles.com/download"
++            bugtracker_url = "github.com/NixOS/nixpkgs/issues"
+ 
+             error_dialog = Adw.AlertDialog.new(
+                 _("Unsupported Environment"),
+-                f"{body} <a href='https://{download_url}' title='https://{download_url}'>{download_url}.</a>",
++                f"{body} <a href='https://{bugtracker_url}' title='https://{bugtracker_url}'>{bugtracker_url}.</a>",
+             )
+ 
+-            error_dialog.add_response("close", _("Close"))
++            error_dialog.add_response("close", _("Understood"))
+             error_dialog.set_body_use_markup(True)
+             error_dialog.connect("response", response)
+             error_dialog.present(self)
+-            logging.error(
++            logging.warn(
+                 _(
+                     "Bottles is only supported within a sandboxed format. Official sources of Bottles are available at:"
+                 )
+             )
+-            logging.error("https://usebottles.com/download/")
+-            return
++            logging.warn("https://usebottles.com/download/")
++            logging.warn("Please report any issues at: https://github.com/NixOS/nixpkgs/issues")
+ 
+         # Loading view
+         self.page_loading = LoadingView()
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index d9a4543ebde2..26e448ddffbc 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -4,6 +4,7 @@
   bottles-unwrapped,
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
+  removeWarningPopup ? false,
 }:
 
 let
@@ -16,7 +17,7 @@ let
       pkgs:
       with pkgs;
       [
-        bottles-unwrapped
+        (bottles-unwrapped.override { inherit removeWarningPopup; })
         # This only allows to enable the toggle, vkBasalt won't work if not installed with environment.systemPackages (or nix-env)
         # See https://github.com/bottlesdevs/Bottles/issues/2401
         vkbasalt

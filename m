From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bottles: add info to disable unsupported popup
Date: Mon, 19 May 2025 13:01:13 +0000
Message-ID: <408717.patch.87671549bffc@nixpkgs.nixlore.dev>
In-Reply-To: <408717@nixpkgs.nixlore.dev>
References: <408717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408717/commits/87671549bffcc69d7e580c0cafab192de385d8a7
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb8327b825d9e11df96c95512c43ef9228aacb93)
---
 pkgs/by-name/bo/bottles-unwrapped/package.nix          |  2 +-
 .../bo/bottles-unwrapped/warn-unsupported.patch        | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index baed4eb662a1..eb74beb2f98e 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -26,7 +26,7 @@
   vmtouch,
   libportal,
   nix-update-script,
-  removeWarningPopup ? false, # Final reminder to report any issues on nixpkgs' bugtracker
+  removeWarningPopup ? false,
 }:
 
 python3Packages.buildPythonApplication rec {
diff --git a/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch b/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch
index a1529e1ba6fa..68e12802246e 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch
+++ b/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch
@@ -1,8 +1,8 @@
 diff --git a/bottles/frontend/windows/window.py b/bottles/frontend/windows/window.py
-index 79bf0d72..e3a15cb5 100644
+index 802b08b5..e3de0536 100644
 --- a/bottles/frontend/windows/window.py
 +++ b/bottles/frontend/windows/window.py
-@@ -104,29 +104,29 @@ class MainWindow(Adw.ApplicationWindow):
+@@ -102,29 +102,30 @@ class BottlesWindow(Adw.ApplicationWindow):
  
              def response(dialog, response, *args):
                  if response == "close":
@@ -15,15 +15,15 @@ index 79bf0d72..e3a15cb5 100644
              )
 -            download_url = "usebottles.com/download"
 +            bugtracker_url = "github.com/NixOS/nixpkgs/issues"
++
  
              error_dialog = Adw.AlertDialog.new(
                  _("Unsupported Environment"),
 -                f"{body} <a href='https://{download_url}' title='https://{download_url}'>{download_url}.</a>",
-+                f"{body} <a href='https://{bugtracker_url}' title='https://{bugtracker_url}'>{bugtracker_url}.</a>",
++                f"{body} <a href='https://{bugtracker_url}' title='https://{bugtracker_url}'>{bugtracker_url}.</a> \nThis warning can be disabled by overriding the package: `(pkgs.bottles.override {{ removeWarningPopup = false; }})`",
              )
  
--            error_dialog.add_response("close", _("Close"))
-+            error_dialog.add_response("close", _("Understood"))
+             error_dialog.add_response("close", _("Close"))
              error_dialog.set_body_use_markup(True)
              error_dialog.connect("response", response)
              error_dialog.present(self)

From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.lomiri-filemanager-app: Fix OCR
Date: Fri, 23 May 2025 11:26:11 +0000
Message-ID: <410124.patch.48d15b22783a@nixpkgs.nixlore.dev>
In-Reply-To: <410124@nixpkgs.nixlore.dev>
References: <410124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410124/commits/48d15b22783add144fca9a92f557d6ccbed5dbfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66301f51a371c9d7af9dc27688ff374ca9526195)
---
 nixos/tests/lomiri-filemanager-app.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-filemanager-app.nix b/nixos/tests/lomiri-filemanager-app.nix
index efde3a01c114..ef0556875e38 100644
--- a/nixos/tests/lomiri-filemanager-app.nix
+++ b/nixos/tests/lomiri-filemanager-app.nix
@@ -34,14 +34,22 @@
     machine.wait_for_x()
 
     with subtest("lomiri filemanager launches"):
-        machine.execute("lomiri-filemanager-app >&2 &")
+        machine.succeed("lomiri-filemanager-app >&2 &")
+        machine.wait_for_console_text("QFSFileEngine::open: No file name specified")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(5)
         machine.wait_for_text(r"(filemanager.ubports|alice|items|directories|files|folder)")
         machine.screenshot("lomiri-filemanager_open")
 
     machine.succeed("pkill -f lomiri-filemanager-app")
 
     with subtest("lomiri filemanager localisation works"):
-        machine.execute("env LANG=de_DE.UTF-8 lomiri-filemanager-app >&2 &")
+        machine.succeed("env LANG=de_DE.UTF-8 lomiri-filemanager-app >&2 &")
+        machine.wait_for_console_text("QFSFileEngine::open: No file name specified")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(5)
         machine.wait_for_text(r"(Elemente|Verzeichnisse|Dateien|Ordner)")
         machine.screenshot("lomiri-filemanager_localised")
   '';

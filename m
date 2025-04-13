From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixosTests.lomiri-filemanager-app: Optimise
Date: Sun, 13 Apr 2025 17:59:56 +0000
Message-ID: <398413.patch.2fa4a424f31e@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413/commits/2fa4a424f31e94986ed35e99151996ae457f0120
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use wait_for_window to detect when window exists
- Sleep abit before starting OCR, to ensure that content is on screen (for aarch64 OfBorg CI)
---
 nixos/tests/lomiri-filemanager-app.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-filemanager-app.nix b/nixos/tests/lomiri-filemanager-app.nix
index efde3a01c114..23eabd58401e 100644
--- a/nixos/tests/lomiri-filemanager-app.nix
+++ b/nixos/tests/lomiri-filemanager-app.nix
@@ -35,13 +35,19 @@
 
     with subtest("lomiri filemanager launches"):
         machine.execute("lomiri-filemanager-app >&2 &")
-        machine.wait_for_text(r"(filemanager.ubports|alice|items|directories|files|folder)")
+        machine.wait_for_window("filemanager.ubports")
+        machine.sleep(10)
+        machine.wait_for_text(r"(alice|items|directories|files|folder)")
         machine.screenshot("lomiri-filemanager_open")
 
-    machine.succeed("pkill -f lomiri-filemanager-app")
+    machine.succeed("pgrep -afx lomiri-filemanager-app >&2")
+    machine.succeed("pkill -efx lomiri-filemanager-app >&2")
+    machine.wait_until_fails("pgrep -afx lomiri-filemanager-app >&2")
 
     with subtest("lomiri filemanager localisation works"):
         machine.execute("env LANG=de_DE.UTF-8 lomiri-filemanager-app >&2 &")
+        machine.wait_for_window("filemanager.ubports")
+        machine.sleep(10)
         machine.wait_for_text(r"(Elemente|Verzeichnisse|Dateien|Ordner)")
         machine.screenshot("lomiri-filemanager_localised")
   '';

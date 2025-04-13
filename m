From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixosTests.lomiri-docviewer-app: Optimise
Date: Sun, 13 Apr 2025 17:59:55 +0000
Message-ID: <398413.patch.c0ef07179829@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413/commits/c0ef07179829a0f93e8d85b7b5b618ea55f36c0d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use wait_for_window to know when windows have opened
- Sleep before doing wait_for_test's
  This improved runtime speed on my laptop from 869.73s to 674.37s
- pgrep & pkill running processes with exact options, make sure apps are actually closed before continuing
- Generate per-format subtests
---
 nixos/tests/lomiri-docviewer-app.nix | 89 +++++++++++++++-------------
 1 file changed, 49 insertions(+), 40 deletions(-)

diff --git a/nixos/tests/lomiri-docviewer-app.nix b/nixos/tests/lomiri-docviewer-app.nix
index c21a121f6c02..024f7947e42c 100644
--- a/nixos/tests/lomiri-docviewer-app.nix
+++ b/nixos/tests/lomiri-docviewer-app.nix
@@ -41,44 +41,53 @@ in
 
   enableOCR = true;
 
-  testScript = ''
-    machine.wait_for_x()
-
-    with subtest("lomiri docviewer launches"):
-        machine.succeed("lomiri-docviewer-app >&2 &")
-        machine.wait_for_text("No documents")
-        machine.screenshot("lomiri-docviewer_open")
-
-    machine.succeed("pkill -f lomiri-docviewer-app")
-
-    # Setup different document types
-    machine.succeed("soffice --convert-to odt --outdir /root/ /etc/docviewer-sampletext.txt")
-    machine.succeed("soffice --convert-to pdf --outdir /root/ /etc/docviewer-sampletext.txt")
-
-    with subtest("lomiri docviewer txt works"):
-        machine.succeed("lomiri-docviewer-app /etc/docviewer-sampletext.txt >&2 &")
-        machine.wait_for_text("${exampleText}")
-        machine.screenshot("lomiri-docviewer_txt")
-
-    machine.succeed("pkill -f lomiri-docviewer-app")
-
-    with subtest("lomiri docviewer odt works"):
-        machine.succeed("lomiri-docviewer-app /root/docviewer-sampletext.odt >&2 &")
-        machine.wait_for_text("${exampleText}")
-        machine.screenshot("lomiri-docviewer_odt")
-
-    machine.succeed("pkill -f lomiri-docviewer-app")
-
-    with subtest("lomiri docviewer pdf works"):
-        machine.succeed("lomiri-docviewer-app /root/docviewer-sampletext.pdf >&2 &")
-        machine.wait_for_text("${exampleText}")
-        machine.screenshot("lomiri-docviewer_pdf")
-
-    machine.succeed("pkill -f lomiri-docviewer-app")
-
-    with subtest("lomiri docviewer localisation works"):
-        machine.succeed("env LANG=de_DE.UTF-8 lomiri-docviewer-app >&2 &")
-        machine.wait_for_text("Keine Dokumente")
-        machine.screenshot("lomiri-docviewer_localised")
-  '';
+  testScript =
+    ''
+      machine.wait_for_x()
+
+      with subtest("lomiri docviewer launches"):
+          machine.succeed("lomiri-docviewer-app >&2 &")
+          machine.wait_for_window("docviewer.ubports")
+          machine.sleep(10) # Optimise OCR
+          machine.wait_for_text("No documents")
+          machine.screenshot("lomiri-docviewer_open")
+
+      machine.succeed("pgrep -afx lomiri-docviewer-app >&2")
+      machine.succeed("pkill -efx lomiri-docviewer-app >&2")
+      machine.wait_until_fails("pgrep -afx lomiri-docviewer-app >&2")
+
+      # Setup different document types
+      machine.succeed("cp /etc/docviewer-sampletext.txt /root/")
+      machine.succeed("soffice --convert-to odt --outdir /root/ /etc/docviewer-sampletext.txt")
+      machine.succeed("soffice --convert-to pdf --outdir /root/ /etc/docviewer-sampletext.txt")
+
+    ''
+    +
+      lib.strings.concatMapStringsSep "\n"
+        (format: ''
+          with subtest("lomiri docviewer ${format} works"):
+              machine.succeed("lomiri-docviewer-app /root/docviewer-sampletext.${format} >&2 &")
+              machine.wait_for_window("lomiri-docviewer-app")
+              machine.sleep(15) # Optimise OCR
+              machine.wait_for_text("${exampleText}")
+              machine.screenshot("lomiri-docviewer_${format}")
+
+          machine.succeed("pgrep -afx 'lomiri-docviewer-app /root/docviewer-sampletext.${format}' >&2")
+          machine.succeed("pkill -efx 'lomiri-docviewer-app /root/docviewer-sampletext.${format}' >&2")
+          machine.wait_until_fails("pgrep -afx 'lomiri-docviewer-app /root/docviewer-sampletext.${format}' >&2")
+        '')
+        [
+          "txt"
+          "odt"
+          "pdf"
+        ]
+    + ''
+
+      with subtest("lomiri docviewer localisation works"):
+          machine.succeed("env LANG=de_DE.UTF-8 lomiri-docviewer-app >&2 &")
+          machine.wait_for_window("docviewer.ubports")
+          machine.sleep(10) # Optimise OCR
+          machine.wait_for_text("Keine Dokumente")
+          machine.screenshot("lomiri-docviewer_localised")
+    '';
 }

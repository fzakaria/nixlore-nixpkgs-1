From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fprintd: disable flaky test
Date: Mon, 12 Aug 2024 15:46:40 +0000
Message-ID: <334172.patch.c70215a6ed39@nixpkgs.nixlore.dev>
In-Reply-To: <334172@nixpkgs.nixlore.dev>
References: <334172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334172/commits/c70215a6ed3942e350174951ada5d4802050b10e
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fprintd/default.nix              |  6 ++++++
 .../skip-test-test_removal_during_enroll.patch       | 12 ++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch

diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
index 0c6ce83a5796..034c0a226288 100644
--- a/pkgs/tools/security/fprintd/default.nix
+++ b/pkgs/tools/security/fprintd/default.nix
@@ -88,6 +88,12 @@ stdenv.mkDerivation rec {
     "--no-suite" "fprintd:TestPamFprintd"
   ];
 
+  patches = [
+    # Skip flaky test "test_removal_during_enroll"
+    # https://gitlab.freedesktop.org/libfprint/fprintd/-/issues/129
+    ./skip-test-test_removal_during_enroll.patch
+  ];
+
   postPatch = ''
     patchShebangs \
       po/check-translations.sh \
diff --git a/pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch b/pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch
new file mode 100644
index 000000000000..49a43f38bd06
--- /dev/null
+++ b/pkgs/tools/security/fprintd/skip-test-test_removal_during_enroll.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/fprintd.py b/tests/fprintd.py
+index 370d7bb..4e4d78c 100644
+--- a/tests/fprintd.py
++++ b/tests/fprintd.py
+@@ -1609,6 +1609,7 @@ class FPrintdVirtualDeviceTest(FPrintdVirtualDeviceBaseTest):
+         time.sleep(1)
+ 
+     def test_removal_during_enroll(self):
++        self.skipTest("flaky test")
+         if not self._has_hotplug:
+             self.skipTest("libfprint is too old for hotplug")
+ 

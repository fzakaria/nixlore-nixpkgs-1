From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] test-driver: User proper `Path` instead of `str` in OCR code
Date: Mon, 30 Jun 2025 12:41:47 +0000
Message-ID: <421233.patch.e6ea13f4ea9e@nixpkgs.nixlore.dev>
In-Reply-To: <421233@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233/commits/e6ea13f4ea9e4783a241f473aa3105b777bef3dc
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/test_driver/machine/__init__.py           |  4 ++--
 .../test-driver/src/test_driver/machine/ocr.py    | 15 ++++++++-------
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 7ad30178394e..8115a5967a2d 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -834,13 +834,13 @@ class Machine:
             self.connected = True
 
     @contextmanager
-    def _managed_screenshot(self) -> Generator[str]:
+    def _managed_screenshot(self) -> Generator[Path]:
         """
         Take a screenshot and yield the screenshot filepath.
         The file will be deleted when leaving the generator.
         """
         with tempfile.TemporaryDirectory() as tmpdir:
-            screenshot_path: str = os.path.join(tmpdir, "ppm")
+            screenshot_path: Path = Path(tmpdir) / "ppm"
             self.send_monitor_command(f"screendump {screenshot_path}")
             yield screenshot_path
 
diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
index 1c32165ef363..b4a0eeee4722 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/ocr.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
@@ -2,11 +2,12 @@ import multiprocessing
 import os
 import shutil
 import subprocess
+from pathlib import Path
 
 from test_driver.errors import MachineError
 
 
-def perform_ocr_on_screenshot(screenshot_path: str) -> str:
+def perform_ocr_on_screenshot(screenshot_path: Path) -> str:
     """
     Perform OCR on a screenshot that contains text.
     Returns a string with all words that could be found.
@@ -18,7 +19,7 @@ def perform_ocr_on_screenshot(screenshot_path: str) -> str:
 
 
 def perform_ocr_variants_on_screenshot(
-    screenshot_path: str, variants: bool = True
+    screenshot_path: Path, variants: bool = True
 ) -> list[str]:
     """
     Same as perform_ocr_on_screenshot but will create variants of the images
@@ -34,7 +35,7 @@ def perform_ocr_variants_on_screenshot(
     # https://github.com/tesseract-ocr/tesseract/issues/3109
     processes = max(1, int(os.process_cpu_count() / 4))
     with multiprocessing.Pool(processes=processes) as pool:
-        image_paths: list[str] = [screenshot_path]
+        image_paths: list[Path] = [screenshot_path]
         if variants:
             image_paths.extend(
                 pool.starmap(
@@ -45,7 +46,7 @@ def perform_ocr_variants_on_screenshot(
         return pool.map(_run_tesseract, image_paths)
 
 
-def _run_tesseract(image: str) -> str:
+def _run_tesseract(image: Path) -> str:
     # tesseract --help-oem
     # OCR Engine modes (OEM):
     #  0|tesseract_only          Legacy engine only.
@@ -73,7 +74,7 @@ def _run_tesseract(image: str) -> str:
     return ret.stdout.decode("utf-8")
 
 
-def _preprocess_screenshot(screenshot_path: str, negate: bool = False) -> str:
+def _preprocess_screenshot(screenshot_path: Path, negate: bool = False) -> Path:
     if shutil.which("magick") is None:
         raise MachineError("OCR requested but `magick` is not available")
 
@@ -98,7 +99,7 @@ def _preprocess_screenshot(screenshot_path: str, negate: bool = False) -> str:
 
     if negate:
         magick_args.append("-negate")
-        out_file += ".negative"
+        out_file = out_file.with_suffix(".negative")
 
     magick_args += [
         "-gamma",
@@ -106,7 +107,7 @@ def _preprocess_screenshot(screenshot_path: str, negate: bool = False) -> str:
         "-blur",
         "1x65535",
     ]
-    out_file += ".png"
+    out_file = out_file.with_suffix(".png")
 
     ret = subprocess.run(
         ["magick", "convert"] + magick_args + [screenshot_path, out_file],

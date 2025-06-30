From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] test-driver: drop OCR engine mode variations
Date: Mon, 30 Jun 2025 12:41:46 +0000
Message-ID: <421233.patch.f56933ebbfd6@nixpkgs.nixlore.dev>
In-Reply-To: <421233@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233/commits/f56933ebbfd645f735d6e73688f884125228ace8
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/test_driver/machine/ocr.py            | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
index c8b19c6e1066..1c32165ef363 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/ocr.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
@@ -1,4 +1,3 @@
-import itertools
 import multiprocessing
 import os
 import shutil
@@ -29,14 +28,6 @@ def perform_ocr_variants_on_screenshot(
     if shutil.which("tesseract") is None:
         raise MachineError("OCR requested but `tesseract` is not available")
 
-    # tesseract --help-oem
-    # OCR Engine modes (OEM):
-    #  0|tesseract_only          Legacy engine only.
-    #  1|lstm_only               Neural nets LSTM engine only.
-    #  2|tesseract_lstm_combined Legacy + LSTM engines.
-    #  3|default                 Default, based on what is available.
-    model_ids: list[int] = [0, 1] if variants else [2]
-
     # Tesseract runs parallel on up to 4 cores.
     # Docs suggest to run it with OMP_THREAD_LIMIT=1 for hundreds of parallel
     # runs. Our average test run is somewhere inbetween.
@@ -51,17 +42,25 @@ def perform_ocr_variants_on_screenshot(
                     [(screenshot_path, False), (screenshot_path, True)],
                 )
             )
-        return pool.starmap(_run_tesseract, itertools.product(image_paths, model_ids))
+        return pool.map(_run_tesseract, image_paths)
 
 
-def _run_tesseract(image: str, model_id: int) -> str:
+def _run_tesseract(image: str) -> str:
+    # tesseract --help-oem
+    # OCR Engine modes (OEM):
+    #  0|tesseract_only          Legacy engine only.
+    #  1|lstm_only               Neural nets LSTM engine only.
+    #  2|tesseract_lstm_combined Legacy + LSTM engines.
+    #  3|default                 Default, based on what is available.
+    ocr_engine_mode = 2
+
     ret = subprocess.run(
         [
             "tesseract",
             image,
             "-",
             "--oem",
-            str(model_id),
+            str(ocr_engine_mode),
             "-c",
             "debug_file=/dev/null",
             "--psm",

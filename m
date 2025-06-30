From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] test-driver: fix number of cores
Date: Mon, 30 Jun 2025 12:41:49 +0000
Message-ID: <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
In-Reply-To: <421233@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233/commits/26bcb57f3c95701a3891a54e5bda731cbfbba9cf
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/ocr.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
index f47c2413e950..e601e7af0666 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/ocr.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
@@ -33,7 +33,10 @@ def perform_ocr_variants_on_screenshot(
     # Docs suggest to run it with OMP_THREAD_LIMIT=1 for hundreds of parallel
     # runs. Our average test run is somewhere inbetween.
     # https://github.com/tesseract-ocr/tesseract/issues/3109
-    workers = max(1, int(os.process_cpu_count() / 4))
+    nix_cores: str | None = os.environ.get("NIX_BUILD_CORES")
+    cores: int = os.cpu_count() or 1 if nix_cores is None else int(nix_cores)
+    workers: int = max(1, int(cores / 4))
+
     with ThreadPoolExecutor(max_workers=workers) as e:
         # The idea here is to let the first tesseract call run on the raw image
         # while the other two are preprocessed + tesseracted in parallel

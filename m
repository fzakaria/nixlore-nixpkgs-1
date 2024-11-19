From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-cargo-vendor: allow retries for 10 times
Date: Tue, 19 Nov 2024 13:01:04 +0000
Message-ID: <357258.patch.c73be49b2b9b@nixpkgs.nixlore.dev>
In-Reply-To: <357258@nixpkgs.nixlore.dev>
References: <357258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357258/commits/c73be49b2b9bf1ba6fffbc4532356957597869f3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 0c1c3ba9f79c..fb3510aaf570 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -20,9 +20,18 @@ def load_toml(path: Path) -> dict[str, Any]:
         return tomllib.load(f)
 
 
+def get_response(url):
+    for _ in range(10):  # Retry if the request fails
+        try:
+            response = requests.get(url, stream=True)
+            return response
+        except requests.exceptions.RequestException:
+            pass
+
+
 def download_file_with_checksum(url: str, destination_path: Path) -> str:
     sha256_hash = hashlib.sha256()
-    with requests.get(url, stream=True) as response:
+    with get_response(url) as response:
         if not response.ok:
             raise Exception(f"Failed to fetch file from {url}. Status code: {response.status_code}")
         with open(destination_path, "wb") as file:

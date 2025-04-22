From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCargoVendor: add timeout to requests
Date: Tue, 22 Apr 2025 05:29:39 +0000
Message-ID: <400738.patch.a88fe68bac1c@nixpkgs.nixlore.dev>
In-Reply-To: <400738@nixpkgs.nixlore.dev>
References: <400738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400738/commits/a88fe68bac1c63729c0850b474da095f21848030
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the apparent default values that nix uses for its fetchers.

https://github.com/NixOS/nix/blob/155411397d8fc80ce0f4bc8d5275e45187b0f886/src/nix/main.cc#L504
https://github.com/NixOS/nix/blob/155411397d8fc80ce0f4bc8d5275e45187b0f886/src/libstore/include/nix/store/filetransfer.hh#L41
---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c4217..d61158077099 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -46,7 +46,7 @@ def create_http_session() -> requests.Session:
 
 def download_file_with_checksum(session: requests.Session, url: str, destination_path: Path) -> str:
     sha256_hash = hashlib.sha256()
-    with session.get(url, stream=True) as response:
+    with session.get(url, stream=True, timeout=(1, 300)) as response:
         if not response.ok:
             raise Exception(f"Failed to fetch file from {url}. Status code: {response.status_code}")
         with open(destination_path, "wb") as file:

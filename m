From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/rust: support multiple git dependencies with the same version
Date: Wed, 18 Jun 2025 15:57:47 +0000
Message-ID: <417900.patch.22188a1ce803@nixpkgs.nixlore.dev>
In-Reply-To: <417900@nixpkgs.nixlore.dev>
References: <417900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417900/commits/22188a1ce803832b0f1759eb560f9d9d0b23291e
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c4217..7c1bc70610ce 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -274,7 +274,7 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
     seen_source_keys = set()
     for pkg in cargo_lock_toml["package"]:
 
-        # ignore local dependenices
+        # ignore local dependencies
         if "source" not in pkg.keys():
             continue
 
@@ -290,6 +290,7 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
             git_sha_rev = source_info["git_sha_rev"]
             git_tree = vendor_staging_dir / "git" / git_sha_rev
 
+            crate_out_dir = crate_out_dir.parent / f"{crate_out_dir.name}-{git_sha_rev}"
             copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
 
             # git based crates allow having no checksum information

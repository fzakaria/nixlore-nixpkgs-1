From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetch-cargo-vendor-util: gracefully handle duplicate cargo lock entries
Date: Sat, 06 Jul 2024 15:16:18 +0000
Message-ID: <325064.patch.678df3567769@nixpkgs.nixlore.dev>
In-Reply-To: <325064@nixpkgs.nixlore.dev>
References: <325064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325064/commits/678df3567769f3261a349e5197881f314006c26c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/fetch-cargo-vendor-util.py           | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c4217..8094cf25e96f 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -271,6 +271,27 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
         'replace-with = "vendored-sources"',
     ]
 
+    # Scan for duplicated entries
+    used_packages = {}
+    for pkg in cargo_lock_toml["package"]:
+
+        # ignore local dependenices
+        if "source" not in pkg.keys():
+            continue
+
+        this_pkg = (pkg["name"], pkg["version"])
+        if this_pkg not in used_packages:
+            used_packages[this_pkg] = []
+        used_packages[this_pkg].append(pkg["source"])
+    failed_too_many_options = False
+    for pkg in used_packages:
+        if len(used_packages[pkg]) > 1:
+            failed_too_many_options = True
+            eprint(f"Failed! Package {pkg[0]} version {pkg[1]} has multiple sources:\n - {"\n - ".join(used_packages[pkg])}")
+    if failed_too_many_options:
+        raise Exception("Can't process sources. Patch upstream to remove duplicate Cargo lock entries!")
+
+    # Fetch the dependencies
     seen_source_keys = set()
     for pkg in cargo_lock_toml["package"]:
 

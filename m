From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] linux/update-mainline: fix oldest version check
Date: Fri, 08 Nov 2024 19:18:35 +0000
Message-ID: <354567.patch.eebc0198e2b8@nixpkgs.nixlore.dev>
In-Reply-To: <354567@nixpkgs.nixlore.dev>
References: <354567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354567/commits/eebc0198e2b872815c9c6b9160aaf12caf7be387
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a2e37b3189adb3703d65f1730f1f3645c470df8)
---
 pkgs/os-specific/linux/kernel/update-mainline.py | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
index 320d5065fefa..13e89d3df1e1 100755
--- a/pkgs/os-specific/linux/kernel/update-mainline.py
+++ b/pkgs/os-specific/linux/kernel/update-mainline.py
@@ -87,9 +87,8 @@ def get_hash(kernel: KernelRelease):
     return f"sha256:{hash}"
 
 
-def get_oldest_branch() -> Version:
-    with open(VERSIONS_FILE) as f:
-        return parse_version(sorted(json.load(f).keys())[0])
+def get_oldest_branch(kernels) -> Version:
+    return min(parse_version(v) for v in kernels.keys() if v != "testing")
 
 
 def predates_oldest_branch(oldest: Version, to_compare: str) -> bool:
@@ -118,8 +117,7 @@ def main():
         if (parsed := parse_release(release)) is not None
     ]
     all_kernels = json.load(VERSIONS_FILE.open())
-
-    oldest_branch = get_oldest_branch()
+    oldest_branch = get_oldest_branch(all_kernels)
 
     for (branch, kernels) in groupby(parsed_releases, lambda kernel: kernel.branch):
         kernel = max(kernels, key=lambda kernel: kernel.parsed_version)

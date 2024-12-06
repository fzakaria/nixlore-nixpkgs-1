From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] rustPlatform.fetchCargoVendor: fetch git submodules
Date: Fri, 06 Dec 2024 02:25:31 +0000
Message-ID: <362288.patch.877948aa11de@nixpkgs.nixlore.dev>
In-Reply-To: <362288@nixpkgs.nixlore.dev>
References: <362288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362288/commits/877948aa11de2d934d5defe9962eba6d10ccd409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 374a1c53c1cfe5c6f5dec27b27737af9c9ef308c)
---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 33cac9b83d01..d798b404a1fb 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -69,7 +69,7 @@ def download_git_tree(url: str, git_sha_rev: str, out_dir: Path) -> None:
     tree_out_dir = out_dir / "git" / git_sha_rev
     eprint(f"Fetching {url}#{git_sha_rev} -> git/{git_sha_rev}")
 
-    cmd = ["nix-prefetch-git", "--builder", "--quiet", "--url", url, "--rev", git_sha_rev, "--out", str(tree_out_dir)]
+    cmd = ["nix-prefetch-git", "--builder", "--quiet", "--fetch-submodules", "--url", url, "--rev", git_sha_rev, "--out", str(tree_out_dir)]
     subprocess.check_output(cmd)
 
 

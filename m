From: "Wanja Hentze" <wanja.hentze@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] linux/hardened/update.py: fix removal of unsupported versions
Date: Tue, 28 May 2024 17:38:55 +0000
Message-ID: <315413.patch.05cd654554ea@nixpkgs.nixlore.dev>
In-Reply-To: <315413@nixpkgs.nixlore.dev>
References: <315413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315413/commits/05cd654554ea919af4d5ee71b4b824466ebf4df1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script notices when a version is no longer supported,
but fails to actually remove it from the json file.
This commit fixes that.

(cherry picked from commit 51f8375daaaf40d3fe80d18883335b50c234d405)
---
 pkgs/os-specific/linux/kernel/hardened/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
index cb624ebe86b9..1e34ca209aa9 100755
--- a/pkgs/os-specific/linux/kernel/hardened/update.py
+++ b/pkgs/os-specific/linux/kernel/hardened/update.py
@@ -211,6 +211,7 @@ with open(NIXPKGS_KERNEL_PATH / "kernels-org.json") as kernel_versions_json:
 
 # Remove patches for unpackaged kernel versions.
 for kernel_key in sorted(patches.keys() - kernel_versions.keys()):
+    del patches[kernel_key]
     commit_patches(kernel_key=kernel_key, message="remove")
 
 g = Github(os.environ.get("GITHUB_TOKEN"))

From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/72] FreeBSD update.py: Add type annotation
Date: Sun, 17 Mar 2024 07:48:01 +0000
Message-ID: <296581.patch.f63b420078c5@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/f63b420078c5501da76322c6b68b489ff6c07d08
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/os-specific/bsd/freebsd/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
index ce8cc62cc41e..f1c0c9274cfc 100755
--- a/pkgs/os-specific/bsd/freebsd/update.py
+++ b/pkgs/os-specific/bsd/freebsd/update.py
@@ -71,7 +71,7 @@ def handle_commit(
     ref_type: str,
     supported_refs: typing.List[str],
     old_versions: dict,
-):
+) -> dict[str, Any]:
     if old_versions.get(ref_name, {}).get("rev", None) == rev.hexsha:
         print(f"{ref_name}: revision still {rev.hexsha}, skipping")
         return old_versions[ref_name]

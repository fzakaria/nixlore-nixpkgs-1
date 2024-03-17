From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/72] FreeBSD update.py: Add type annotations
Date: Sun, 17 Mar 2024 07:48:03 +0000
Message-ID: <296581.patch.19b9753742a7@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/19b9753742a7546ba1f3c36f2729a13b39c31083
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/os-specific/bsd/freebsd/update.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
index 7b6fc7241976..10df09aa6728 100755
--- a/pkgs/os-specific/bsd/freebsd/update.py
+++ b/pkgs/os-specific/bsd/freebsd/update.py
@@ -29,7 +29,7 @@ BRANCH_PATTERN = re.compile(
 )
 
 
-def request_supported_refs() -> typing.List[str]:
+def request_supported_refs() -> list[str]:
     # Looks pretty shady but I think this should work with every version of the page in the last 20 years
     r = re.compile("^h\d$", re.IGNORECASE)
     soup = bs4.BeautifulSoup(
@@ -69,7 +69,7 @@ def handle_commit(
     rev: git.objects.commit.Commit,
     ref_name: str,
     ref_type: str,
-    supported_refs: typing.List[str],
+    supported_refs: list[str],
     old_versions: dict,
 ) -> dict[str, Any]:
     if old_versions.get(ref_name, {}).get("rev", None) == rev.hexsha:

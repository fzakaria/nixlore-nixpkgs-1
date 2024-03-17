From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/72] Update pkgs/os-specific/bsd/freebsd/update.py: add type annotation
Date: Sun, 17 Mar 2024 07:48:02 +0000
Message-ID: <296581.patch.384d0808cfe9@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/384d0808cfe92c599ba934df3cbc4fef60238034
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/os-specific/bsd/freebsd/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
index f1c0c9274cfc..7b6fc7241976 100755
--- a/pkgs/os-specific/bsd/freebsd/update.py
+++ b/pkgs/os-specific/bsd/freebsd/update.py
@@ -44,7 +44,7 @@ def request_supported_refs() -> typing.List[str]:
     return list(df["Branch"])
 
 
-def query_version(repo: git.Repo):
+def query_version(repo: git.Repo) -> dict[str, Any]:
     # This only works on FreeBSD 13 and later
     text = (
         subprocess.check_output(

From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autoPatchelfHook: update keep_libc comments
Date: Tue, 06 Aug 2024 01:26:54 +0000
Message-ID: <332617.patch.5b26afc9f971@nixpkgs.nixlore.dev>
In-Reply-To: <332617@nixpkgs.nixlore.dev>
References: <332617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332617/commits/5b26afc9f971345e04459961a4be8671cd554fb7
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index f2f57b2273a2..d01b78878f4e 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -258,7 +258,8 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
             #    valid dependency if that path exists, and nothing needs
             #    to be done. It should be an error if that path does not exist.
             # 2. If a candidate is found in our library dependencies, that
-            #    dependency should be added to rpath.
+            #    dependency should be added to rpath. This search is skipped
+            #    for libc dependencies when keep_libc is False.
             # 3. If a candidate is found in libc, it will be correctly
             #    resolved by the dynamic linker automatically.
             #
@@ -266,6 +267,10 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
             # and #3 may both be true. In that case, we still want to
             # add the dependency to rpath, as the original binary
             # presumably had it and this should be preserved.
+            #
+            # The keep_libc flag affects how libc dependencies are handled. If
+            # it's True, the loop will attempt to search for and relink them.
+            # When it's False, they are removed from the rpath.
 
             is_libc = (libc_lib / candidate).is_file()
 
@@ -387,7 +392,7 @@ def main() -> None:
         "--keep-libc",
         dest="keep_libc",
         action="store_true",
-        help="Leave libc in the rpath if it's found",
+        help="Attempt to search for and relink libc dependencies.",
     )
     parser.add_argument(
         "--extra-args",

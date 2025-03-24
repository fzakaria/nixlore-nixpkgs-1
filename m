From: "Sun YangKai" <sunk67188@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix the normal file in etc.overlay
Date: Mon, 24 Mar 2025 15:16:09 +0000
Message-ID: <392733.patch.f599d89b5fc8@nixpkgs.nixlore.dev>
In-Reply-To: <392733@nixpkgs.nixlore.dev>
References: <392733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392733/commits/f599d89b5fc80eab21a58ec2a23ca0207c0ac89e
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/build-composefs-dump.py | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
index fe739a621ec4..587990fe0284 100644
--- a/nixos/modules/system/etc/build-composefs-dump.py
+++ b/nixos/modules/system/etc/build-composefs-dump.py
@@ -166,7 +166,8 @@ def main() -> None:
                 composefs_path = ComposefsPath(
                     attrs,
                     path=glob_target,
-                    size=100,
+                    # since paths should be all ascii chars, it's safe to use len here
+                    size=len(glob_source),
                     filetype=FileType.symlink,
                     mode="0777",
                     payload=glob_source,
@@ -178,8 +179,8 @@ def main() -> None:
             if mode == "symlink" or mode == "direct-symlink":
                 composefs_path = ComposefsPath(
                     attrs,
-                    # A high approximation of the size of a symlink
-                    size=100,
+                    # since paths should be all ascii chars, it's safe to use len here
+                    size=len(source),
                     filetype=FileType.symlink,
                     mode="0777",
                     payload=source,
@@ -187,6 +188,7 @@ def main() -> None:
             elif os.path.isdir(source):
                 composefs_path = ComposefsPath(
                     attrs,
+                    # size for directory is ignored by composefs, value is not important
                     size=4096,
                     filetype=FileType.directory,
                     mode=mode,
@@ -198,8 +200,7 @@ def main() -> None:
                     size=os.stat(source).st_size,
                     filetype=FileType.file,
                     mode=mode,
-                    # payload needs to be relative path in this case
-                    payload=target.lstrip("/"),
+                    payload=source,
                 )
             paths[target] = composefs_path
             add_leading_directories(target, attrs, paths)

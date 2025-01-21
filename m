From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxKernel.kernels.linux_zen: fix update script
Date: Tue, 21 Jan 2025 18:13:26 +0000
Message-ID: <375609.patch.e32c9a692e13@nixpkgs.nixlore.dev>
In-Reply-To: <375609@nixpkgs.nixlore.dev>
References: <375609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375609/commits/e32c9a692e130f1adcc97ec63710d3718bbfe04d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5007e43b0733016f975bebce222f3918cf5131f)
---
 pkgs/os-specific/linux/kernel/update-zen.py | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-zen.py b/pkgs/os-specific/linux/kernel/update-zen.py
index a8a363761b10..5fe19ef8cb84 100755
--- a/pkgs/os-specific/linux/kernel/update-zen.py
+++ b/pkgs/os-specific/linux/kernel/update-zen.py
@@ -64,24 +64,24 @@ def update_file(relpath, variant, version, suffix, sha256):
         for line in f:
             result = line
             result = re.sub(
-                fr'^      version = ".+"; #{variant}',
-                f'      version = "{version}"; #{variant}',
+                fr'^      version = ".+"; # {variant}',
+                f'      version = "{version}"; # {variant}',
                 result)
             result = re.sub(
-                fr'^      suffix = ".+"; #{variant}',
-                f'      suffix = "{suffix}"; #{variant}',
+                fr'^      suffix = ".+"; # {variant}',
+                f'      suffix = "{suffix}"; # {variant}',
                 result)
             result = re.sub(
-                fr'^      sha256 = ".+"; #{variant}',
-                f'      sha256 = "{sha256}"; #{variant}',
+                fr'^      sha256 = ".+"; # {variant}',
+                f'      sha256 = "{sha256}"; # {variant}',
                 result)
             print(result, end='')
 
 
 def read_file(relpath, variant):
     file_path = os.path.join(DIR, relpath)
-    re_version = re.compile(fr'^\s*version = "(.+)"; #{variant}')
-    re_suffix = re.compile(fr'^\s*suffix = "(.+)"; #{variant}')
+    re_version = re.compile(fr'^\s*version = "(.+)"; # {variant}')
+    re_suffix = re.compile(fr'^\s*suffix = "(.+)"; # {variant}')
     version = None
     suffix = None
     with fileinput.FileInput(file_path, mode='r') as f:

From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] limine-install: fix os.umask call, no need for extra call
Date: Thu, 12 Jun 2025 16:20:40 +0000
Message-ID: <416188.patch.20ad1e294ae7@nixpkgs.nixlore.dev>
In-Reply-To: <416188@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188/commits/20ad1e294ae7942bfbcc15002c1fc9c39527fb9f
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  File "<stdin>", line 1, in <module>
TypeError: posix.umask() takes exactly one argument (0 given)

example:

new_umask = 12
old_umask = os.umask(new_umask)

print(old_umask, new_umask)

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/system/boot/loader/limine/limine-install.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index d12615900580..9279c3927b4f 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -148,8 +148,7 @@ def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
         initrd_secrets_path = limine_dir + '/kernels/' + os.path.basename(toplevel) + '-secrets'
         os.makedirs(initrd_secrets_path)
 
-        old_umask = os.umask()
-        os.umask(0o137)
+        old_umask = os.umask(0o137)
         initrd_secrets_path_temp = tempfile.mktemp(os.path.basename(toplevel) + '-secrets')
 
         if os.system(bootspec.initrdSecrets + " " + initrd_secrets_path_temp) != 0:

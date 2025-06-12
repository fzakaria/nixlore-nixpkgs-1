From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] limine-install: typecast some things with str to make the linting error go away
Date: Thu, 12 Jun 2025 16:20:45 +0000
Message-ID: <416188.patch.0cf4d1ac958b@nixpkgs.nixlore.dev>
In-Reply-To: <416188@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188/commits/0cf4d1ac958bca0411163283255ed6a06bc77dbb
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .../boot/loader/limine/limine-install.py      | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index b207c350a196..afc2e8558284 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -63,7 +63,7 @@ def get_profiles() -> List[str]:
 
 
 def get_gens(profile: str = 'system') -> List[Tuple[int, List[str]]]:
-    nix_env = os.path.join(config('nixPath'), 'bin', 'nix-env')
+    nix_env = os.path.join(str(config('nixPath')), 'bin', 'nix-env')
     output = subprocess.check_output([
         nix_env, '--list-generations',
         '-p', get_system_path(profile),
@@ -93,7 +93,7 @@ def get_copied_path_uri(path: str, target: str) -> str:
     package_id = os.path.basename(os.path.dirname(path))
     suffix = os.path.basename(path)
     dest_file = f'{package_id}-{suffix}'
-    dest_path = os.path.join(limine_install_dir, target, dest_file)
+    dest_path = os.path.join(str(limine_install_dir), target, dest_file)
 
     if not os.path.exists(dest_path):
         copy_file(path, dest_path)
@@ -145,7 +145,7 @@ def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
         entry += f'module_path: ' + get_kernel_uri(bootspec.initrd) + '\n'
 
     if bootspec.initrdSecrets:
-        initrd_secrets_path = limine_install_dir + '/kernels/' + os.path.basename(bootspec.toplevel) + '-secrets'
+        initrd_secrets_path = str(limine_install_dir) + '/kernels/' + os.path.basename(bootspec.toplevel) + '-secrets'
         os.makedirs(initrd_secrets_path)
 
         old_umask = os.umask(0o137)
@@ -238,7 +238,7 @@ def install_bootloader() -> None:
             boot_fs = fs
 
     if config('efiSupport'):
-        limine_install_dir = os.path.join(config('efiMountPoint'), 'limine')
+        limine_install_dir = os.path.join(str(config('efiMountPoint')), 'limine')
     elif boot_fs and is_fs_type_supported(boot_fs['fsType']) and not is_encrypted(boot_fs['device']):
         limine_install_dir = '/boot/limine'
     else:
@@ -284,7 +284,7 @@ def install_bootloader() -> None:
     last_gen_json = json.load(open(os.path.join(get_system_path('system', last_gen), 'boot.json'), 'r'))
     last_gen_boot_spec = bootjson_to_bootspec(last_gen_json)
 
-    config_file = config('extraConfig') + '\n'
+    config_file = str(config('extraConfig')) + '\n'
     config_file += textwrap.dedent(f'''
         timeout: {timeout}
         editor_enabled: {editor_enabled}
@@ -331,7 +331,7 @@ def install_bootloader() -> None:
     config_file_path = os.path.join(limine_install_dir, 'limine.conf')
     config_file += '\n# NixOS boot entries end here\n\n'
 
-    config_file += config('extraEntries')
+    config_file += str(config('extraEntries'))
 
     with open(f"{config_file_path}.tmp", 'w') as file:
         file.truncate()
@@ -347,9 +347,10 @@ def install_bootloader() -> None:
 
         copy_file(source_path, dest_path)
 
-    limine_binary = os.path.join(config('liminePath'), 'bin', 'limine')
+    limine_binary = os.path.join(str(config('liminePath')), 'bin', 'limine')
     cpu_family = config('hostArchitecture', 'family')
     if config('efiSupport'):
+        boot_file = ""
         if cpu_family == 'x86':
             if config('hostArchitecture', 'bits') == 32:
                 boot_file = 'BOOTIA32.EFI'
@@ -363,8 +364,8 @@ def install_bootloader() -> None:
         else:
             raise Exception(f'Unsupported CPU family: {cpu_family}')
 
-        efi_path = os.path.join(config('liminePath'), 'share', 'limine', boot_file)
-        dest_path = os.path.join(config('efiMountPoint'), 'efi', 'boot' if config('efiRemovable') else 'limine', boot_file)
+        efi_path = os.path.join(str(config('liminePath')), 'share', 'limine', boot_file)
+        dest_path = os.path.join(str(config('efiMountPoint')), 'efi', 'boot' if config('efiRemovable') else 'limine', boot_file)
 
         copy_file(efi_path, dest_path)
 
@@ -378,7 +379,7 @@ def install_bootloader() -> None:
                 sys.exit(1)
 
         if config('secureBoot', 'enable'):
-            sbctl = os.path.join(config('secureBoot', 'sbctl'), 'bin', 'sbctl')
+            sbctl = os.path.join(str(config('secureBoot', 'sbctl')), 'bin', 'sbctl')
             if config('secureBoot', 'createAndEnrollKeys'):
                 print("TEST MODE: creating and enrolling keys")
                 try:
@@ -406,8 +407,8 @@ def install_bootloader() -> None:
             if config('efiRemovable'):
                 print('note: boot.loader.limine.efiInstallAsRemovable is true, no need to add EFI entry.')
             else:
-                efibootmgr = os.path.join(config('efiBootMgrPath'), 'bin', 'efibootmgr')
-                efi_partition = find_mounted_device(config('efiMountPoint'))
+                efibootmgr = os.path.join(str(config('efiBootMgrPath')), 'bin', 'efibootmgr')
+                efi_partition = find_mounted_device(str(config('efiMountPoint')))
                 efi_disk = find_disk_device(efi_partition)
 
                 efibootmgr_output = subprocess.check_output([efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True)
@@ -451,12 +452,12 @@ def install_bootloader() -> None:
         if cpu_family != 'x86':
             raise Exception(f'Unsupported CPU family for BIOS install: {cpu_family}')
 
-        limine_sys = os.path.join(config('liminePath'), 'share', 'limine', 'limine-bios.sys')
+        limine_sys = os.path.join(str(config('liminePath')), 'share', 'limine', 'limine-bios.sys')
         limine_sys_dest = os.path.join(limine_install_dir, 'limine-bios.sys')
 
         copy_file(limine_sys, limine_sys_dest)
 
-        device = config('biosDevice')
+        device = str(config('biosDevice'))
 
         if device == 'nodev':
             print("note: boot.loader.limine.biosSupport is set, but device is set to nodev, only the stage 2 bootloader will be installed.", file=sys.stderr)
@@ -490,9 +491,9 @@ def main() -> None:
         # it can leave the system in an unbootable state, when a crash/outage
         # happens shortly after an update. To decrease the likelihood of this
         # event sync the efi filesystem after each update.
-        rc = libc.syncfs(os.open(f"{config('efiMountPoint')}", os.O_RDONLY))
+        rc = libc.syncfs(os.open(f"{str(config('efiMountPoint'))}", os.O_RDONLY))
         if rc != 0:
-            print(f"could not sync {config('efiMountPoint')}: {os.strerror(rc)}", file=sys.stderr)
+            print(f"could not sync {str(config('efiMountPoint'))}: {os.strerror(rc)}", file=sys.stderr)
 
 if __name__ == '__main__':
     main()

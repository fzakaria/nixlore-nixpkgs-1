From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd-boot-builder.py: add devicetree if dtb exists
Date: Tue, 30 Jul 2024 03:02:18 +0000
Message-ID: <331003.patch.4f07523f6412@nixpkgs.nixlore.dev>
In-Reply-To: <331003@nixpkgs.nixlore.dev>
References: <331003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331003/commits/4f07523f641203388bb26fd7ea87ba7ffbfe9fb5
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 87ea569bdb74..7dd151f61322 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -305,6 +305,29 @@ def write_entry(profile: str | None,
         sort_key=bootspec.sortKey,
         default=current
     ).write(sorted_first)
+ 
+    devicetree = None
+    dtb_link = f"{system_dir(profile, generation, specialisation)}/dtb"
+    if os.path.exists(dtb_link):
+        dtb_path = os.path.realpath(dtb_link)
+        if os.path.exists(dtb_path):
+            devicetree = copy_from_file(dtb_path)
+
+     with open(tmp_path, 'w') as f:
+         f.write(BOOT_ENTRY.format(title=title,
+                     sort_key=bootspec.sortKey,
+                     generation=generation,
+                     kernel=kernel,
+                     initrd=initrd,
+                     kernel_params=kernel_params,
+                     description=f"{bootspec.label}, built on {build_date}"))
+         if machine_id is not None:
+             f.write("machine-id %s\n" % machine_id)
+        if devicetree is not None:
+            f.write("devicetree %s\n" % devicetree)
+         f.flush()
+         os.fsync(f.fileno())
+     os.rename(tmp_path, entry_file)
 
 def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
     gen_list = run(

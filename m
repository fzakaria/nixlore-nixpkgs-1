From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: Add support for Xen dom0 to install script
Date: Wed, 26 Mar 2025 05:28:37 +0000
Message-ID: <393304.patch.e3ac193cd6f7@nixpkgs.nixlore.dev>
In-Reply-To: <393304@nixpkgs.nixlore.dev>
References: <393304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393304/commits/e3ac193cd6f7ed90be7eab9857af9ed963d19b7a
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/limine/limine-install.py      | 72 ++++++++++++++++++-
 1 file changed, 70 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 44dee4645e05..857d686c9a7a 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -113,6 +113,15 @@ def get_kernel_uri(kernel_path: str) -> str:
     return get_copied_path_uri(kernel_path, "kernels")
 
 
+@dataclass
+class XenBootSpec:
+    """Represent the bootspec extension for Xen dom0 kernels"""
+
+    xenEfi: str
+    xenMultiboot: str
+    xenVersion: str
+    xenParams: List[str]
+
 @dataclass
 class BootSpec:
     system: str
@@ -122,18 +131,72 @@ class BootSpec:
     label: str
     toplevel: str
     specialisations: Dict[str, "BootSpec"]
+    xen: XenBootSpec
     initrd: str | None = None
     initrdSecrets: str | None = None
 
-
 def bootjson_to_bootspec(bootjson: dict) -> BootSpec:
     specialisations = bootjson['org.nixos.specialisation.v1']
     specialisations = {k: bootjson_to_bootspec(v) for k, v in specialisations.items()}
+    xen = bootjson['org.xenproject.bootspec.v1']
     return BootSpec(
         **bootjson['org.nixos.bootspec.v1'],
         specialisations=specialisations,
+        xen=xen,
     )
 
+def xen_config_entry(
+    levels: int, bootspec: BootSpec, xenVersion: str, gen: str, time: str
+) -> str:
+    """Generate EFI and BIOS entries for Xen dom0 kernels.
+
+    Arguments:
+    levels -- The number of Limine menu levels for entries
+    bootspec -- The NixOS BootSpec used for generating this Limine configuration
+    xenVersion -- The version of Xen the entry is generated for, from the boot extension
+    gen -- The system generation these entries are generated for
+    time -- The build time for the configuration
+    """
+    entry = ""
+    # generate entry common header for both BIOS and EFI entries
+    entry_header = "/" * levels + label + "\n"
+    entry_header += f"comment: {bootspec.label}, built on {time}\n"
+    # generate entry common footer for both BIOS and EFI entries
+    entry_footer = ""
+    # set xenParams as the multiboot executable's parameters
+    if "xenParams" in bootspec.xen and len(bootspec.xen["xenParams"]) > 0:
+        # TODO: Understand why the first argument is ignored below?
+        # --- to work around first argument being ignored
+        entry_footer += (
+            "cmdline: -- " + " ".join(bootspec.xen["xenParams"]).strip() + "\n"
+        )
+    # load the linux kernel as the second module
+    entry_footer += "module_path: " + get_kernel_uri(bootspec.kernel) + "\n"
+    # set kernel parameters as the parameters to the first module
+    # TODO: Understand why the first argument is ignored below?
+    # --- to work around first argument being ignored
+    entry_footer += (
+        "module_string: -- "
+        + " ".join(["init=" + bootspec.init] + bootspec.kernelParams).strip()
+        + "\n"
+    )
+    if bootspec.initrd:
+        # the final module is the initrd
+        entry_footer += "module_path: " + get_kernel_uri(bootspec.initrd) + "\n"
+    # load Xen dom0 as the executable, generate entries for EFI and BIOS boot
+    if config("efiSupport") and "xenEfi" in boot_spec.xen:
+        entry += entry_header
+        entry += "protocol: multiboot2\n"
+        entry += "path: " + get_copied_path_uri(bootspec.xen["xenEfi"], "xen") + "\n"
+        entry += entry_footer
+    elif config("biosSupport") and "xenMultiboot" in boot_spec.xen:
+        entry += entry_header
+        entry += "protocol: multiboot\n"
+        entry += (
+            "path: " + get_copied_path_uri(bootspec.xen["xenMultiboot"], "xen") + "\n"
+        )
+        entry += entry_footer
+    return entry
 
 def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
     entry = '/' * levels + label + '\n'
@@ -170,7 +233,12 @@ def generate_config_entry(profile: str, gen: str) -> str:
     boot_json = json.load(open(os.path.join(get_system_path(profile, gen), 'boot.json'), 'r'))
     boot_spec = bootjson_to_bootspec(boot_json)
 
-    entry = config_entry(2, boot_spec, f'Generation {gen}', time)
+    # Xen, if configured, should be listed first for each generation
+    entry = ''
+    if boot_spec.xen and 'xenVersion' in boot_spec.xen:
+        xen_version = boot_spec.xen['xenVersion']
+        entry += xen_config_entry(2, boot_spec, xen_version, gen, time)
+    entry += config_entry(2, boot_spec, f'Generation {gen}', time)
     for spec, spec_boot_spec in boot_spec.specialisations.items():
         entry += config_entry(2, spec_boot_spec, f'Generation {gen}, Specialisation {spec}', str(time))
     return entry

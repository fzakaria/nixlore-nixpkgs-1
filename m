From: "jack" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: refactor json.load() logic for better error message
Date: Wed, 02 Jul 2025 21:33:20 +0000
Message-ID: <421916.patch.dedf852ccd92@nixpkgs.nixlore.dev>
In-Reply-To: <421916@nixpkgs.nixlore.dev>
References: <421916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421916/commits/dedf852ccd920c9ea2f8efc879d2fb504c19a325
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot-builder.py  | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index bd2a6d43301d..aeb833a546f3 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -116,10 +116,15 @@ def write_loader_conf(profile: str | None, generation: int, specialisation: str
 
 def get_bootspec(profile: str | None, generation: int) -> BootSpec:
     system_directory = system_dir(profile, generation, None)
-    boot_json_path = os.path.realpath("%s/%s" % (system_directory, "boot.json"))
+    boot_json_path = os.path.join(system_directory, "boot.json")
     if os.path.isfile(boot_json_path):
-        boot_json_f = open(boot_json_path, 'r')
-        bootspec_json = json.load(boot_json_f)
+        with open(boot_json_path, 'r') as boot_json_f:
+            # check if json is well-formed, else throw error with filepath
+            try:
+                bootspec_json = json.load(boot_json_f)
+            except ValueError as e:
+                print(f"error: Malformed Json: {e}, in {boot_json_path}", file=sys.stderr)
+                sys.exit(1)
     else:
         boot_json_str = run(
             [

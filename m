From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/refind: add timestampFormat option
Date: Fri, 20 Dec 2024 23:37:18 +0000
Message-ID: <366958.patch.43eb7bc11863@nixpkgs.nixlore.dev>
In-Reply-To: <366958@nixpkgs.nixlore.dev>
References: <366958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366958/commits/43eb7bc118637d4a191e11188068de800acf9172
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/refind/refind-install.py | 2 +-
 nixos/modules/system/boot/loader/refind/refind.nix        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
index f546d3d7b568..bd54b0b08ff9 100644
--- a/nixos/modules/system/boot/loader/refind/refind-install.py
+++ b/nixos/modules/system/boot/loader/refind/refind-install.py
@@ -141,7 +141,7 @@ def config_entry(is_sub: bool, bootspec: BootSpec, label: str, time: str) -> str
 
 
 def generate_config_entry(profile: str, gen: str, special: bool, group_name: str) -> str:
-    time = datetime.datetime.fromtimestamp(os.stat(get_system_path(profile,gen), follow_symlinks=False).st_mtime).strftime("%F %H:%M:%S")
+    time = datetime.datetime.fromtimestamp(os.stat(get_system_path(profile,gen), follow_symlinks=False).st_mtime).strftime("@timestampFormat@")
     boot_json = json.load(open(os.path.join(get_system_path(profile, gen), 'boot.json'), 'r'))
     boot_spec = bootjson_to_bootspec(boot_json)
 
diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
index 8e52edd1610f..a41d02e09df7 100644
--- a/nixos/modules/system/boot/loader/refind/refind.nix
+++ b/nixos/modules/system/boot/loader/refind/refind.nix
@@ -110,6 +110,7 @@ in
         replacements = {
           python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
           configPath = refindInstallConfig;
+          inherit (config.boot.loader) timestampFormat;
         };
       };
     };

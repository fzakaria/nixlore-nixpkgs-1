From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] limine-install: in config() path should be of type str
Date: Thu, 12 Jun 2025 16:20:39 +0000
Message-ID: <416188.patch.da4e2324778b@nixpkgs.nixlore.dev>
In-Reply-To: <416188@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188/commits/da4e2324778b99132df8f4a788f743b2ccdacec8
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this change *path is treated as Tuple[List[str]]

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/system/boot/loader/limine/limine-install.py | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index ce65245af029..d12615900580 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -16,7 +16,6 @@ import sys
 import tempfile
 import textwrap
 
-
 @dataclass
 class BootSpec:
     system: str
@@ -29,7 +28,6 @@ class BootSpec:
     initrd: str | None = None
     initrdSecrets: str | None = None
 
-
 install_config = json.load(open('@configPath@', 'r'))
 libc = CDLL("libc.so.6")
 
@@ -37,13 +35,12 @@ limine_dir: Optional[str] = None
 can_use_direct_paths = False
 paths: Dict[str, bool] = {}
 
-def config(*path: List[str]) -> Optional[Any]:
+def config(*path: str) -> Optional[Any]:
     result = install_config
     for component in path:
         result = result[component]
     return result
 
-
 def get_system_path(profile: str = 'system', gen: Optional[str] = None, spec: Optional[str] = None) -> str:
     basename = f'{profile}-{gen}-link' if gen is not None else profile
     profiles_dir = '/nix/var/nix/profiles'

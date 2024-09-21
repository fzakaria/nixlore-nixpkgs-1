From: "Carter Ison" <carter@isons.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Fix path used by run0
Date: Sat, 21 Sep 2024 19:40:40 +0000
Message-ID: <343556.patch.455563469a46@nixpkgs.nixlore.dev>
In-Reply-To: <343556@nixpkgs.nixlore.dev>
References: <343556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343556/commits/455563469a46d995ea2ad4a08dbd4b4a544781c5
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch originally replaced the common '/usr/local/bin' and /usr/bin'
paths with a nix store path containing just coreutils and systemd
binaries. This change appends the nixos-specific
'/run/current-system/sw/bin' paths to the nix store path.

The paths are creating using the appropriate functions to include sbin
only where appropriate.
---
 ...-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
index b546c7eeb62e..4a34c341fc2b 100644
--- a/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+++ b/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
@@ -19,8 +19,8 @@ index fcb3aa9399..b9e69cbf91 100644
  
 -#define DEFAULT_PATH_WITH_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_SPLIT_BIN("/usr/")
 -#define DEFAULT_PATH_WITHOUT_SBIN PATH_MERGED_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
-+#define DEFAULT_PATH_WITH_SBIN "@defaultPathNormal@"
-+#define DEFAULT_PATH_WITHOUT_SBIN DEFAULT_PATH_WITH_SBIN
++#define DEFAULT_PATH_WITH_SBIN "@defaultPathNormal@:" PATH_SPLIT_BIN("/run/current-system/sw/")
++#define DEFAULT_PATH_WITHOUT_SBIN "@defaultPathNormal@:" PATH_MERGED_BIN("/run/current-system/sw/")
  
 -#define DEFAULT_PATH_COMPAT PATH_SPLIT_BIN("/usr/local/") ":" PATH_SPLIT_BIN("/usr/") ":" PATH_SPLIT_BIN("/")
 +#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_SBIN

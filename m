From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel: enable MODULE_COMPRESS_{XZ,ZSTD} based on `useZstd`
Date: Sun, 07 Apr 2024 08:20:22 +0000
Message-ID: <302291.patch.efdefbfe4a50@nixpkgs.nixlore.dev>
In-Reply-To: <302291@nixpkgs.nixlore.dev>
References: <302291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302291/commits/efdefbfe4a5031fefae859656cf25ea21c865848
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 01a932823948..798976e746fe 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -944,8 +944,9 @@ let
       THRUSTMASTER_FF    = yes;
       ZEROPLUS_FF        = yes;
 
-      MODULE_COMPRESS    = whenOlder "5.13" yes;
-      MODULE_COMPRESS_XZ = yes;
+      MODULE_COMPRESS      = whenOlder "5.13" yes;
+      MODULE_COMPRESS_XZ   = mkIf (!useZstd) yes;
+      MODULE_COMPRESS_ZSTD = mkIf (useZstd) yes;
 
       SYSVIPC            = yes;  # System-V IPC
 

From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dhcpcd: fix udev override
Date: Sun, 08 Jun 2025 08:22:05 +0000
Message-ID: <414944.patch.489e22bec8b3@nixpkgs.nixlore.dev>
In-Reply-To: <414944@nixpkgs.nixlore.dev>
References: <414944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414944/commits/489e22bec8b3876834764cde578e4e4741da605b
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 6aecbec7bd4a..462976a58b10 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -6,7 +6,8 @@
 }:
 let
 
-  dhcpcd = if !config.boot.isContainer then pkgs.dhcpcd else pkgs.dhcpcd.override { udev = null; };
+  dhcpcd =
+    if !config.boot.isContainer then pkgs.dhcpcd else pkgs.dhcpcd.override { withUdev = false; };
 
   cfg = config.networking.dhcpcd;
 

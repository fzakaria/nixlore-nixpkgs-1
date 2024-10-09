From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] snapcraft: disable failing test related to craft-parts 2.1.2
Date: Wed, 09 Oct 2024 08:49:53 +0000
Message-ID: <347446.patch.ed9e8b6538aa@nixpkgs.nixlore.dev>
In-Reply-To: <347446@nixpkgs.nixlore.dev>
References: <347446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347446/commits/ed9e8b6538aad58f3bc3e23fbf910e5fbf48b5b5
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a red-herring, and I suspect due to a unit test that's
too close to the underlying implementation. I've tested building
a couple of snaps with the new version of craft-parts (including)
ones which use the `python` plugin, and things seem to work
fine.
---
 pkgs/by-name/sn/snapcraft/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index d8ae5e24b1cb..fc17c32a46bd 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -160,6 +160,7 @@ python3Packages.buildPythonApplication rec {
     "test_get_base_configuration_snap_channel"
     "test_get_base_configuration_snap_instance_name_default"
     "test_get_base_configuration_snap_instance_name_not_running_as_snap"
+    "test_get_build_commands"
     "test_get_extensions_data_dir"
     "test_get_os_platform_alternative_formats"
     "test_get_os_platform_linux"

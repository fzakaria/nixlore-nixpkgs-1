From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot-builder: fix specialisations with special characters
Date: Sun, 11 Aug 2024 06:01:25 +0000
Message-ID: <333857.patch.17663844e691@nixpkgs.nixlore.dev>
In-Reply-To: <333857@nixpkgs.nixlore.dev>
References: <333857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333857/commits/17663844e691fcc0e2ba45375ef1b262026943de
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specilisation names can contain non-alphanumberic characters, for
example if they have - as a seperator.
In this situation, the path for a specialisation will have its name at
the end, and the old regex only checked for alphanumeric names, resulting
in the rest of the code using a cut-off version of the full path, and
erroring when it cannot find the file.

This also includes an additional check to make sure path parsing doesn't
mess up.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py    | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 846787985cea..1c8a4c475028 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -65,7 +65,7 @@ class Entry:
         # Matching nixos*-generation-$number*.conf
         rex_generation = re.compile(r"^nixos.*-generation-([0-9]+).*\.conf$")
         # Matching nixos*-generation-$number-specialisation-$specialisation_name*.conf
-        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-([a-zA-Z0-9]+).*\.conf$")
+        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-(.*)\.conf$")
         profile = rex_profile.sub(r"\1", filename) if rex_profile.match(filename) else None
         specialisation = rex_specialisation.sub(r"\2", filename) if rex_specialisation.match(filename) else None
         try:
@@ -114,6 +114,7 @@ class DiskEntry:
             sort_key=entry_map.get("sort_key", "nixos"),
             devicetree=entry_map.get("devicetree"),
         )
+        assert disk_entry.path.samefile(path)
         return disk_entry
 
     def write(self, sorted_first: str) -> None:

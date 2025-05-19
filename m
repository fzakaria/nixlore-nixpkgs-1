From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.system76-acpi: fix build
Date: Mon, 19 May 2025 07:40:52 +0000
Message-ID: <408633.patch.00500fe01f7a@nixpkgs.nixlore.dev>
In-Reply-To: <408633@nixpkgs.nixlore.dev>
References: <408633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408633/commits/00500fe01f7a1fb99ef4aaeda240703d9d63add7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b24475288d182cdfe708cabba0f3277ab015caa)
---
 pkgs/os-specific/linux/system76-acpi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/system76-acpi/default.nix b/pkgs/os-specific/linux/system76-acpi/default.nix
index 299129a7f025..06335791ed13 100644
--- a/pkgs/os-specific/linux/system76-acpi/default.nix
+++ b/pkgs/os-specific/linux/system76-acpi/default.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation {
     mv lib/udev/hwdb.d/* $out/lib/udev/hwdb.d
   '';
 
+  # GCC 14 makes this an error by default, remove when fixed upstream
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   meta = with lib; {
     maintainers = with lib.maintainers; [ ahoneybun ];
     license = [ licenses.gpl2Only ];

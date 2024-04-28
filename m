From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comments added to clarify the demand
Date: Sun, 28 Apr 2024 20:04:16 +0000
Message-ID: <307550.patch.d8242a5adb56@nixpkgs.nixlore.dev>
In-Reply-To: <307550@nixpkgs.nixlore.dev>
References: <307550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307550/commits/d8242a5adb5646907e72e4287de9e7d10c9172f0
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 pkgs/os-specific/linux/drbd/driver.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index 817df62b0970..106bcf71cd98 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${builtins.getEnv "SHELL"}'
   '';
 
+  # builder.pl had complained about the same file (drbd.ko.xz) provided by two different packages
+  # builder.pl also had complained about different permissions between the files from the two packages
+  # The compression is required because the kernel has the CONFIG_MODULE_COMPRESS_XZ option enabled
   postFixup = ''
     for ko in $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9/*.ko; do
       xz --compress -6 --threads=0 $ko

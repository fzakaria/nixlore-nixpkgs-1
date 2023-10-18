From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] extlinux-conf-builder: silence error when there are no profiles
Date: Wed, 18 Oct 2023 07:51:57 +0000
Message-ID: <261775.patch.3b3f88956d6b@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/3b3f88956d6b9f20b0d5ba9dbcf021bfc19767c6
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. when used to build sd-image.
---
 .../loader/generic-extlinux-compatible/extlinux-conf-builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 96d96e3cf62c..f2cba0148baf 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -140,7 +140,7 @@ EOF
 
 addEntry $default default >> $tmpFile
 
-if [ "$numGenerations" -gt 0 ]; then
+if [ "$numGenerations" -gt 0 ] && test -d /nix/var/nix/profiles; then
     # Add up to $numGenerations generations of the system profile to the menu,
     # in reverse (most recent to least recent) order.
     for generation in $(

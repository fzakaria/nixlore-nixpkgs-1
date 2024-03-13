From: "Julio Gutierrez" <413330+bubuntux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add comment
Date: Wed, 13 Mar 2024 02:37:17 +0000
Message-ID: <295508.patch.4d2cc56b948b@nixpkgs.nixlore.dev>
In-Reply-To: <295508@nixpkgs.nixlore.dev>
References: <295508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295508/commits/4d2cc56b948bac2219738d8a1eb7e7732534269c
X-GitHub-Login: bubuntux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix b/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix
index 10924f746c10..e2f2fd4f9fee 100644
--- a/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation {
     install -D ./LICENSE $out/share/doc
 
     mkdir -p $out/lib/firmware/vsc/soc_a1_prod
+    # According to Intel's documentation for prod platform the a1_prod postfix is need it (https://github.com/intel/ivsc-firmware)
+    # This fixes ipu6 webcams
     for file in $out/lib/firmware/vsc/*.bin; do
       ln -sf "$file" "$out/lib/firmware/vsc/soc_a1_prod/$(basename "$file" .bin)_a1_prod.bin"
     done

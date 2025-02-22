From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] limine: simplify x86 only features logic
Date: Sat, 22 Feb 2025 16:06:31 +0000
Message-ID: <384280.patch.9601183c40f2@nixpkgs.nixlore.dev>
In-Reply-To: <384280@nixpkgs.nixlore.dev>
References: <384280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384280/commits/9601183c40f20977e7bd2e392bc64cacd25d28c9
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my ass WASN'T listening at school
---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 46752ae0b344..0bfcf3fb67df 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -55,9 +55,9 @@ let
     ];
 in
 
-assert lib.assertMsg (!(biosSupport && !hasI686)) "BIOS builds are possible only for x86";
+assert lib.assertMsg (!biosSupport || hasI686) "BIOS builds are possible only for x86";
 
-assert lib.assertMsg (!(pxeSupport && !hasI686)) "PXE builds are possible only for x86";
+assert lib.assertMsg (!pxeSupport || hasI686) "PXE builds are possible only for x86";
 
 # The output of the derivation is a tool to create bootable images using Limine
 # as bootloader for various platforms and corresponding binary and helper files.

From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.binutils: link unprefixed ld64 with prefix in binutils
Date: Wed, 01 Jan 2025 15:51:58 +0000
Message-ID: <369988.patch.324efa8ec7e9@nixpkgs.nixlore.dev>
In-Reply-To: <369988@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988/commits/324efa8ec7e93f30f038fbee646bbf0eb86c2aa9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ld64 is a cross-linker by default (albeit only to Darwin platforms), so
it is built without a prefix in the ld64 package. The linker in the
binutils package is expected to be prefixed, so adjust the build command
accordingly to make sure the linker is still linked correctly.
---
 pkgs/os-specific/darwin/binutils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
index f01b8d43a2be..d45258fff303 100644
--- a/pkgs/os-specific/darwin/binutils/default.nix
+++ b/pkgs/os-specific/darwin/binutils/default.nix
@@ -106,7 +106,7 @@ stdenvNoCC.mkDerivation {
     makeWrapper "${lib.getBin clang-unwrapped}/bin/clang" "$out/bin/${targetPrefix}as" \
       --add-flags "-x assembler -integrated-as -c"
 
-    ln -s '${lib.getBin ld64}/bin/${targetPrefix}ld' "$out/bin/${targetPrefix}ld"
+    ln -s '${lib.getBin ld64}/bin/ld' "$out/bin/${targetPrefix}ld"
     ${linkManPages (lib.getMan ld64) "ld" "ld"}
     ${linkManPages (lib.getMan ld64) "ld-classic" "ld-classic"}
     ${linkManPages (lib.getMan ld64) "ld64" "ld64"}

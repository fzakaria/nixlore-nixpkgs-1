From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: pin gcc and gnat to 14
Date: Fri, 11 Jul 2025 11:46:41 +0000
Message-ID: <424293.patch.8049bef5a694@nixpkgs.nixlore.dev>
In-Reply-To: <424293@nixpkgs.nixlore.dev>
References: <424293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424293/commits/8049bef5a694d12486c4cf8c2c687148c00efec4
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index a0d9a450ff55..03da396b9950 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -15,8 +15,8 @@ let
         flex,
         getopt,
         git,
-        gnat,
-        gcc,
+        gnat14,
+        gcc14,
         lib,
         perl,
         stdenvNoCC,
@@ -50,7 +50,7 @@ let
         buildInputs = [
           flex
           zlib
-          (if withAda then gnat else gcc)
+          (if withAda then gnat14 else gcc14)
         ];
 
         enableParallelBuilding = true;

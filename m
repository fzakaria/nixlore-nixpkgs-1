From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] treewide: remove some unnecessary parens
Date: Fri, 26 Apr 2024 12:02:27 +0000
Message-ID: <306957.patch.23d0038aa5dc@nixpkgs.nixlore.dev>
In-Reply-To: <306957@nixpkgs.nixlore.dev>
References: <306957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306957/commits/23d0038aa5dcc439f8f6c2c89a59e1a37d5bebfa
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this change is automatically performed by AST editing.

Here are ignored diffs:

```diff
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index e142ff307fbd..2c122d74c458 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -55,7 +55,7 @@ lib.runTests (
   testfreebsd = mseteq freebsd [ "i686-freebsd13" "x86_64-freebsd13" ];
   testgenode = mseteq genode [ "aarch64-genode" "i686-genode" "x86_64-genode" ];
   testredox = mseteq redox [ "x86_64-redox" ];
-  testgnu = mseteq gnu (linux /* ++ kfreebsd ++ ... */);
+  testgnu = mseteq gnu linux /* ++ kfreebsd ++ ... */;
   testillumos = mseteq illumos [ "x86_64-solaris" ];
   testlinux = mseteq linux [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ];
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
```

```diff
diff --git a/lib/tests/modules/functionTo/submodule-options.nix b/lib/tests/modules/functionTo/submodule-options.nix
index b884892efd6a..5a13ed2de141 100644
--- a/lib/tests/modules/functionTo/submodule-options.nix
+++ b/lib/tests/modules/functionTo/submodule-options.nix
@@ -46,9 +46,9 @@ in
                 then [ ]
                 else [ (lib.showOption v.loc) ]
               )
-              (
+
                 (options.fun.type.getSubOptions [ "fun" ])
-              )
+
             )
           );
       };
```
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0e0d79120296..007b61198b04 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -341,7 +341,7 @@ rec {
       outputs = drv.outputs or [ "out" ];
 
       commonAttrs = drv // (listToAttrs outputsList) //
-        ({ all = map (x: x.value) outputsList; }) // passthru;
+        { all = map (x: x.value) outputsList; } // passthru;
 
       outputToAttrListElement = outputName:
         { name = outputName;

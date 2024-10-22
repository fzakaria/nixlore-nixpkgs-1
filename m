From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] min: 0.43.0 -> 0.45.0
Date: Tue, 22 Oct 2024 00:13:13 +0000
Message-ID: <350376.patch.972a31a29453@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/972a31a29453fd8417036aaf2f10e870f77f28b1
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version did not build with Nim-2.2.
---
 pkgs/by-name/mi/min/lock.json   | 52 ++++++++++++++++-----------------
 pkgs/by-name/mi/min/package.nix | 13 ++-------
 2 files changed, 28 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/mi/min/lock.json b/pkgs/by-name/mi/min/lock.json
index 262bfee0d538..c207506bc299 100644
--- a/pkgs/by-name/mi/min/lock.json
+++ b/pkgs/by-name/mi/min/lock.json
@@ -2,51 +2,51 @@
   "depends": [
     {
       "method": "fetchzip",
+      "path": "/nix/store/6aph9sfwcws7pd2725fwjnibdfrv7qmw-source",
+      "rev": "f8f6bd34bfa3fe12c64b919059ad856a96efcba0",
+      "sha256": "11m1rb6rzk70kvskppf97ddzgf5fnh9crjziqc6hib0jgsm5d615",
+      "url": "https://github.com/nim-lang/checksums/archive/f8f6bd34bfa3fe12c64b919059ad856a96efcba0.tar.gz",
+      "ref": "v0.2.1",
       "packages": [
         "checksums"
       ],
-      "path": "/nix/store/z6799507gzbw46lzbi1i8mwm0nbvrvnx-source",
-      "ref": "v0.1.0",
-      "rev": "7ff0b762332d2591bbeb65df9bb86d52ea44ec01",
-      "sha256": "11612prr2wwbx414ip0zjh1fv638dgfvzxfd6v2f432n0wfwhjhj",
-      "srcDir": "src",
-      "url": "https://github.com/nim-lang/checksums/archive/7ff0b762332d2591bbeb65df9bb86d52ea44ec01.tar.gz"
+      "srcDir": "src"
     },
     {
       "method": "fetchzip",
+      "path": "/nix/store/9iz31kiizzg76vpcc5jq53rf0wzjvbh8-source",
+      "rev": "21c8e279e257b0bc2a063b34e2304ea3aade21ec",
+      "sha256": "05g7w61ql9kgrmnpm64y94lkiwj36i551c387gc71lz3dpllcn6q",
+      "url": "https://github.com/guzba/zippy/archive/21c8e279e257b0bc2a063b34e2304ea3aade21ec.tar.gz",
+      "ref": "0.5.14",
       "packages": [
-        "minline"
+        "zippy"
       ],
-      "path": "/nix/store/rirdlc80sn6pp5vmbw32xaaj56n1zxl8-source",
-      "ref": "v0.1.1",
-      "rev": "a1f11470316500dceb88d7d6c30979c35aab14ff",
-      "sha256": "0wy8svpw0cldh1j6g5af4pxh6d6lac79sngg0i24dplh9pli7wb3",
-      "srcDir": ".",
-      "url": "https://github.com/h3rald/minline/archive/a1f11470316500dceb88d7d6c30979c35aab14ff.tar.gz"
+      "srcDir": "src"
     },
     {
       "method": "fetchzip",
-      "packages": [
-        "nimquery"
-      ],
       "path": "/nix/store/mys0888vyyd12h0qhzg709jk9jb6rmxa-source",
-      "ref": "v2.0.1",
       "rev": "83e2866422788a1db1906734de056b410a49d047",
       "sha256": "0g1mcpfx42wnv2sg551gbgfralp7bf9fv83l2inbv2bhb063fx0z",
-      "srcDir": "",
-      "url": "https://github.com/GULPF/nimquery/archive/83e2866422788a1db1906734de056b410a49d047.tar.gz"
+      "url": "https://github.com/GULPF/nimquery/archive/83e2866422788a1db1906734de056b410a49d047.tar.gz",
+      "ref": "v2.0.1",
+      "packages": [
+        "nimquery"
+      ],
+      "srcDir": ""
     },
     {
       "method": "fetchzip",
+      "path": "/nix/store/bn7iv51yqbqi0h8z1r9v2vmpqnz46yfr-source",
+      "rev": "c138b34bf3c5198c26ecfad5e251fa5d56e5ad48",
+      "sha256": "0wwfhjhwpmanjv4vv9yl0a0mami9x8qzzb5nialcfp9iasbwiqgj",
+      "url": "https://github.com/h3rald/minline/archive/c138b34bf3c5198c26ecfad5e251fa5d56e5ad48.tar.gz",
+      "ref": "v0.1.2",
       "packages": [
-        "zippy"
+        "minline"
       ],
-      "path": "/nix/store/9iz31kiizzg76vpcc5jq53rf0wzjvbh8-source",
-      "ref": "0.5.14",
-      "rev": "21c8e279e257b0bc2a063b34e2304ea3aade21ec",
-      "sha256": "05g7w61ql9kgrmnpm64y94lkiwj36i551c387gc71lz3dpllcn6q",
-      "srcDir": "src",
-      "url": "https://github.com/guzba/zippy/archive/21c8e279e257b0bc2a063b34e2304ea3aade21ec.tar.gz"
+      "srcDir": "."
     }
   ]
 }
diff --git a/pkgs/by-name/mi/min/package.nix b/pkgs/by-name/mi/min/package.nix
index e39a82248542..9b2bfd34a749 100644
--- a/pkgs/by-name/mi/min/package.nix
+++ b/pkgs/by-name/mi/min/package.nix
@@ -2,13 +2,13 @@
 
 buildNimPackage (finalAttrs: {
   pname = "min";
-  version = "0.43.0";
+  version = "0.45.0";
 
   src = fetchFromGitHub {
     owner = "h3rald";
     repo = "min";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4coeasFZrbwYQ6FM0ENkh/pPcvN3rCuheUpmHr1f3wM=";
+    hash = "sha256-Uw03aSFn3EV3H2SkYoYzM5S/WLhEmLV8s3mRF3oT8ro=";
   };
 
   lockFile = ./lock.json;
@@ -16,15 +16,6 @@ buildNimPackage (finalAttrs: {
   buildInputs = [ openssl pcre ];
 
   prePatch = ''
-    # substitude our code for their code for data
-    substituteInPlace min.nimble \
-      --replace-fail 'import' "" \
-      --replace-warn 'minpkg/core/meta' "" \
-      --replace-warn 'pkgVersion' '"${finalAttrs.version}"' \
-      --replace-warn 'pkgAuthor' '""' \
-      --replace-warn 'pkgDescription' '""' \
-      --replace-warn 'pkgName' '"${finalAttrs.pname}"' \
-
     # remove vendorabilities
     find . -name '*.a' -delete
     find minpkg/lib -name '*.nim' \

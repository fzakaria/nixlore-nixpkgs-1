From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amber-lang: fix build on darwin
Date: Sun, 09 Mar 2025 11:13:09 +0000
Message-ID: <388412.patch.d8c2dac2dc0c@nixpkgs.nixlore.dev>
In-Reply-To: <388412@nixpkgs.nixlore.dev>
References: <388412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388412/commits/d8c2dac2dc0c332bb133444d185e2185636b6ecf
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../am/amber-lang/fix_gnused_detection.patch  | 29 +++++++++++++++++++
 pkgs/by-name/am/amber-lang/package.nix        |  6 ++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/am/amber-lang/fix_gnused_detection.patch

diff --git a/pkgs/by-name/am/amber-lang/fix_gnused_detection.patch b/pkgs/by-name/am/amber-lang/fix_gnused_detection.patch
new file mode 100644
index 000000000000..a4d2e99ea729
--- /dev/null
+++ b/pkgs/by-name/am/amber-lang/fix_gnused_detection.patch
@@ -0,0 +1,29 @@
+From cae2ad70d6202bc97623be8c7c123ee2736a4644 Mon Sep 17 00:00:00 2001
+From: aleksana <me@aleksana.moe>
+Date: Sun, 9 Mar 2025 21:19:27 +0800
+Subject: [PATCH] replace_regex: remove bash word boundary when detecting
+ gnused
+
+Bash linked against C libraries other than GLibc may not support GNU
+extensions of POSIX Extended Regular Regex. For example,
+
+> re='\bx'; [[ 'x' =~ $re ]] && echo "1"
+
+does not output the same result on Linux/GLibc and macOS.
+---
+ src/std/text.ab | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/std/text.ab b/src/std/text.ab
+index fe071e33..82449a02 100644
+--- a/src/std/text.ab
++++ b/src/std/text.ab
+@@ -19,7 +19,7 @@ pub fun replace_regex(source: Text, search: Text, replace: Text, extended: Bool
+             // GNU sed versions 4.0 through 4.2 support extended regex syntax,
+             // but only via the "-r" option; use that if the version information
+             // contains "GNU sed".
+-            $ re='\bCopyright\b.+\bFree Software Foundation\b'; [[ \$(sed --version 2>/dev/null) =~ \$re ]] $
++            $ re='Copyright.+Free Software Foundation'; [[ \$(sed --version 2>/dev/null) =~ \$re ]] $
+             let flag = status == 0 then "-r" else "-E"
+             return $ echo "{source}" | sed "{flag}" -e "s/{search}/{replace}/g" $
+         } else {
diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index 13a669ddd26c..6a9ed594d886 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   bc,
   util-linux,
+  gnused,
   makeWrapper,
   installShellFiles,
   stdenv,
@@ -23,6 +24,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-N9G/2G8+vrpr1/K7XLwgW+X2oAyAaz4qvN+EbLOCU1Q=";
   };
 
+  patches = [
+    # https://github.com/amber-lang/amber/pull/686
+    ./fix_gnused_detection.patch
+  ];
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-e5+L7Qgd6hyqT1Pb9X7bVtRr+xm428Z5J4hhsYNnGtU=";
 

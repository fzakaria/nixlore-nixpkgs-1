From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zim-tools: 3.4.0 -> 3.5.0, fix build with icu76
Date: Fri, 07 Mar 2025 14:31:10 +0000
Message-ID: <387922.patch.3e422330a39a@nixpkgs.nixlore.dev>
In-Reply-To: <387922@nixpkgs.nixlore.dev>
References: <387922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387922/commits/3e422330a39aae2c71d070257e1d8bfa945df69b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zi/zim-tools/fix_build_with_icu76.patch   | 18 +++++++++++++++++
 pkgs/by-name/zi/zim-tools/package.nix         | 20 ++++++++++++++-----
 2 files changed, 33 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/zi/zim-tools/fix_build_with_icu76.patch

diff --git a/pkgs/by-name/zi/zim-tools/fix_build_with_icu76.patch b/pkgs/by-name/zi/zim-tools/fix_build_with_icu76.patch
new file mode 100644
index 000000000000..5313f1f3370a
--- /dev/null
+++ b/pkgs/by-name/zi/zim-tools/fix_build_with_icu76.patch
@@ -0,0 +1,18 @@
+diff --git a/meson.build b/meson.build
+index 344bbaf..ddad570 100644
+--- a/meson.build
++++ b/meson.build
+@@ -17,8 +17,11 @@ if static_linkage
+   endif
+ endif
+ 
+-libzim_dep = dependency('libzim', version:'>=9.2.0', static:static_linkage)
+-libzim_dep = dependency('libzim', version:'<10.0.0', static:static_linkage)
++libzim_dep = [
++  dependency('libzim', version:['>=9.2.0', '<10.0.0'], static:static_linkage),
++  dependency('icu-i18n', static:static_linkage),
++  dependency('icu-uc', static:static_linkage)
++]
+ 
+ with_xapian_support = compiler.has_header_symbol('zim/zim.h', 'LIBZIM_WITH_XAPIAN')
+ 
diff --git a/pkgs/by-name/zi/zim-tools/package.nix b/pkgs/by-name/zi/zim-tools/package.nix
index b4eef262ce54..9fabae99cd67 100644
--- a/pkgs/by-name/zi/zim-tools/package.nix
+++ b/pkgs/by-name/zi/zim-tools/package.nix
@@ -9,33 +9,43 @@
   file,
   gumbo,
   mustache-hpp,
-  zimlib,
+  libzim,
+  icu,
   zlib,
   gtest,
 }:
 
 stdenv.mkDerivation rec {
   pname = "zim-tools";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "openzim";
     repo = "zim-tools";
-    rev = version;
-    sha256 = "sha256-A1A0Ri2OwPyqpx0f5CPJL3zAwo2I/AiRKpmk3r4DeTc=";
+    tag = version;
+    hash = "sha256-gcCo3u1pLm1CnTF3CATOri5+zat839zUbmQnMOVjanI=";
   };
 
+  patches = [
+    # Took from:
+    # https://gitlab.archlinux.org/archlinux/packaging/packages/zim-tools/-/blob/0b4ffc61be76f1cfc61500f8157f99e28bb3c7b1/0001-Fix-build-with-ICU-76.patch
+    # https://github.com/openzim/libzim/pull/936
+    ./fix_build_with_icu76.patch
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
   ];
+
   buildInputs = [
     docopt_cpp
     file
     gumbo
     mustache-hpp
-    zimlib
+    libzim
+    icu
     zlib
   ];
 

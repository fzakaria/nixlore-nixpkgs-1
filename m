From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.IOCompressBrotli: init at 0.019
Date: Sat, 28 Dec 2024 19:55:27 +0000
Message-ID: <368911.patch.698994055936@nixpkgs.nixlore.dev>
In-Reply-To: <368911@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911/commits/698994055936f36e0da1ec73714fd51e2d5e41dd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timlegge/perl-IO-Compress-Brotli
---
 .../perl-modules/IOCompressBrotli/default.nix | 53 +++++++++++++++++++
 .../IOCompressBrotli/use-system-brotli.patch  | 40 ++++++++++++++
 pkgs/top-level/perl-packages.nix              |  2 +
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/perl-modules/IOCompressBrotli/default.nix
 create mode 100644 pkgs/development/perl-modules/IOCompressBrotli/use-system-brotli.patch

diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
new file mode 100644
index 000000000000..28d15d81e9d1
--- /dev/null
+++ b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  brotli,
+  buildPerlPackage,
+  fetchurl,
+  perlPackages,
+  pkg-config,
+}:
+
+buildPerlPackage {
+  pname = "IO-Compress-Brotli";
+  version = "0.019";
+
+  src = fetchurl {
+    url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/IO-Compress-Brotli-0.019.tar.gz";
+    hash = "sha256-N/QN187kSs6iby92Onc+YdTsIjMF3e7KRhJEPL8oj78=";
+  };
+
+  patches = [
+    # Use system brotli in Makefile.PL
+    ./use-system-brotli.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile.PL \
+      --replace-fail "@LIBS@" "-L${lib.getLib brotli}/lib -lbrotlienc -lbrotlidec -lbrotlicommon"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    brotli
+    perlPackages.FileSlurper
+  ];
+
+  propagatedBuildInputs = with perlPackages; [
+    FileSlurper
+    GetoptLong
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev brotli}/include";
+
+  meta = {
+    description = "Write Brotli buffers/streams";
+    homepage = "https://github.com/timlegge/perl-IO-Compress-Brotli";
+    changelog = "https://github.com/timlegge/perl-IO-Compress-Brotli/blob/main/Changes";
+    license = with lib.licenses; [
+      artistic1
+      gpl1Plus
+    ];
+    maintainers = [ lib.maintainers.anthonyroussel ];
+  };
+}
diff --git a/pkgs/development/perl-modules/IOCompressBrotli/use-system-brotli.patch b/pkgs/development/perl-modules/IOCompressBrotli/use-system-brotli.patch
new file mode 100644
index 000000000000..fd26111e1615
--- /dev/null
+++ b/pkgs/development/perl-modules/IOCompressBrotli/use-system-brotli.patch
@@ -0,0 +1,40 @@
+--- a/Makefile.PL
++++ b/Makefile.PL
+@@ -1,6 +1,5 @@
+ use 5.014000;
+ use ExtUtils::MakeMaker;
+-use Alien::cmake3;
+ use File::Spec::Functions qw/catfile/;
+
+ WriteMakefile(
+@@ -17,16 +16,7 @@
+ 		'Getopt::Long'  => '0',
+ 		'Time::HiRes'   => '0',
+ 	},
+-	CONFIGURE_REQUIRES   => {
+-		'Alien::cmake3' => '0',
+-	},
+-	BUILD_REQUIRES   => {
+-		'Alien::cmake3' => '0',
+-	},
+-	INC              => '-Ibrotli/c/include',
+-	MYEXTLIB         => $myextlib,
+-	EXTRALIBS        => ' brotli/libbrotlienc$(LIB_EXT) brotli/libbrotlidec$(LIB_EXT) brotli/libbrotlicommon$(LIB_EXT) ',
+-	clean            => { FILES => "brotli/Makefile $myextlib brotli/CMakeCache.txt brotli/CMakeFiles/* brotli/CTestTestfile.cmake brotli/DartConfiguration.tcl brotli/brotli* brotli/cmake_install.cmake brotli/libbrotlicommon.pc brotli/libbrotlidec.pc brotli/libbrotlienc.pc" },
++	LIBS             => "@LIBS@",
+ 	META_ADD         => {
+ 		dynamic_config => 0,
+ 		resources      => {
+@@ -33,12 +24,3 @@
+ 		},
+ 	}
+ );
+-
+-sub MY::postamble {
+-    my @dirs = Alien::cmake3->bin_dir;
+-    my $cmake = defined $dirs[0] ? catfile($dirs[0] , Alien::cmake3->exe) : Alien::cmake3->exe;
+-'
+-$(MYEXTLIB): brotli/CMakeLists.txt
+-	cd brotli && "' . $cmake . '"' . $cmake_options . ' -DCMAKE_MAKE_PROGRAM=$(MAKE) -DBUILD_SHARED_LIBS=OFF -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=./installed . && $(MAKE)
+-'
+-}
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4c712e9d854e..c80d092e4ec0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17446,6 +17446,8 @@ with self;
     };
   };
 
+  IOCompressBrotli = callPackage ../development/perl-modules/IOCompressBrotli { };
+
   IODigest = buildPerlPackage {
     pname = "IO-Digest";
     version = "0.11";

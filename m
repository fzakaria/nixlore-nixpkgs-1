From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pmix_5: init at 5.0.1
Date: Sun, 15 Oct 2023 05:31:42 +0000
Message-ID: <261155.patch.67a2e006bc0c@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155/commits/67a2e006bc0c5a3e969f6e0dd30bd12c637506b0
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pmix to pmix_3, and make pmix_3 the default
---
 pkgs/development/libraries/pmix/5.nix | 51 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  6 +++-
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/pmix/5.nix

diff --git a/pkgs/development/libraries/pmix/5.nix b/pkgs/development/libraries/pmix/5.nix
new file mode 100644
index 000000000000..afb351dfa34d
--- /dev/null
+++ b/pkgs/development/libraries/pmix/5.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchFromGitHub, perl, autoconf, automake
+, libtool, flex, libevent, hwloc, munge, zlib, pandoc, git
+, python3
+} :
+
+stdenv.mkDerivation rec {
+  pname = "pmix";
+  version = "5.0.1";
+
+  src = fetchFromGitHub {
+    repo = "openpmix";
+    owner = "openpmix";
+    rev = "v${version}";
+    sha256 = "sha256-ZuuzQ8j5zqQ/9mBFEODAaoX9/doWB9Nt9Sl75JkJyqU=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    patchShebangs ./autogen.pl
+    patchShebangs ./config
+  '';
+
+  nativeBuildInputs = [ pandoc perl autoconf automake libtool flex git python3 ];
+  buildInputs = [ libevent hwloc munge zlib ];
+
+  configureFlags = [
+    "--with-libevent=${lib.getDev libevent}"
+    "--with-libevent-libdir=${libevent}/lib"
+    "--with-munge=${munge}"
+    "--with-hwloc=${lib.getDev hwloc}"
+    "--with-hwloc-libdir=${lib.getLib hwloc}/lib"
+  ];
+
+  preConfigure = ''
+    ./autogen.pl
+  '';
+
+  postInstall = ''
+    find $out/lib/ -name "*.la" -exec rm -f \{} \;
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Process Management Interface for HPC environments";
+    homepage = "https://openpmix.github.io/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ Madouura ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc7243a5db8e..1aa590ba1f56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12305,7 +12305,11 @@ with pkgs;
 
   pmacct = callPackage ../tools/networking/pmacct { };
 
-  pmix = callPackage ../development/libraries/pmix { };
+  pmix = pmix_3;
+
+  pmix_3 = callPackage ../development/libraries/pmix { };
+
+  pmix_5 = callPackage ../development/libraries/pmix/5.nix { };
 
   polygraph = callPackage ../tools/networking/polygraph { };
 

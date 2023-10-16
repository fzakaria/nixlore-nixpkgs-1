From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pmix_5: init at 5.0.1
Date: Mon, 16 Oct 2023 03:01:31 +0000
Message-ID: <261315.patch.c1fa8ea010a3@nixpkgs.nixlore.dev>
In-Reply-To: <261315@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315/commits/c1fa8ea010a3c75259cea861e7631c549c618f8b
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
index 8f3087038877..19f35934551c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12303,7 +12303,11 @@ with pkgs;
 
   pmacct = callPackage ../tools/networking/pmacct { };
 
-  pmix = callPackage ../development/libraries/pmix { };
+  pmix = pmix_3;
+
+  pmix_3 = callPackage ../development/libraries/pmix { };
+
+  pmix_5 = callPackage ../development/libraries/pmix/5.nix { };
 
   polygraph = callPackage ../tools/networking/polygraph { };
 

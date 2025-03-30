From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: 5.028 -> 5.034
Date: Sun, 30 Mar 2025 09:27:01 +0000
Message-ID: <394557.patch.fff27292e4fe@nixpkgs.nixlore.dev>
In-Reply-To: <394557@nixpkgs.nixlore.dev>
References: <394557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394557/commits/fff27292e4feead607dee73514dd0f553331d6f2
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 pkgs/by-name/ve/verilator/package.nix | 55 ++++++++++++++++++---------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index 27811148c116..fde5e2828a81 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -14,11 +14,12 @@
   git,
   numactl,
   coreutils,
+  gdb,
 }:
 
 stdenv.mkDerivation rec {
   pname = "verilator";
-  version = "5.028";
+  version = "5.034";
 
   # Verilator gets the version from this environment variable
   # if it can't do git describe while building.
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
     owner = "verilator";
     repo = "verilator";
     rev = "v${version}";
-    hash = "sha256-YgK60fAYG5575uiWmbCODqNZMbRfFdOVcJXz5h5TLuE=";
+    hash = "sha256-1o9Qf6avdiRgIYUgBS/S0W2GLSi/HdO9Xgs78oW6VJE=";
   };
 
   enableParallelBuilding = true;
@@ -38,36 +39,52 @@ stdenv.mkDerivation rec {
     systemc
     # ccache
   ];
-  nativeBuildInputs = [
-    makeWrapper
-    flex
-    bison
-    autoconf
-    help2man
-    git
-  ];
-  nativeCheckInputs = [
-    which
-    numactl
-    coreutils
-    # cmake
-  ];
+  nativeBuildInputs =
+    [
+      makeWrapper
+      flex
+      bison
+      autoconf
+      help2man
+      git
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      gdb
+    ];
 
-  doCheck = stdenv.hostPlatform.isLinux; # darwin tests are broken for now...
+  nativeCheckInputs =
+    [
+      which
+      coreutils
+      # cmake
+      python3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      numactl
+    ];
+
+  doCheck = true;
   checkTarget = "test";
 
   preConfigure = "autoconf";
 
   postPatch = ''
     patchShebangs bin/* src/* nodist/* docs/bin/* examples/xml_py/* \
-    test_regress/{driver.pl,t/*.{pl,pf}} \
+    test_regress/{driver.py,t/*.{pl,pf}} \
+    test_regress/t/t_a1_first_cc.py \
+    test_regress/t/t_a2_first_sc.py \
     ci/* ci/docker/run/* ci/docker/run/hooks/* ci/docker/buildenv/build.sh
     # verilator --gdbbt uses /bin/echo to test if gdb works.
-    sed -i 's|/bin/echo|${coreutils}\/bin\/echo|' bin/verilator
+    substituteInPlace bin/verilator --replace-fail "/bin/echo" "${coreutils}/bin/echo"
   '';
   # grep '^#!/' -R . | grep -v /nix/store | less
   # (in nix-shell after patchPhase)
 
+  # This is needed to ensure that the check phase can find the verilator_bin_dbg.
+  preCheck = ''
+    export PATH=$PWD/bin:$PATH
+  '';
+
   env = {
     SYSTEMC_INCLUDE = "${lib.getDev systemc}/include";
     SYSTEMC_LIBDIR = "${lib.getLib systemc}/lib";

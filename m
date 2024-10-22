From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grap: move to by-name
Date: Tue, 22 Oct 2024 04:51:39 +0000
Message-ID: <350401.patch.0cf95386a9fa@nixpkgs.nixlore.dev>
In-Reply-To: <350401@nixpkgs.nixlore.dev>
References: <350401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350401/commits/0cf95386a9fae508397fd39a04236bb28b015ed1
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grap/package.nix     | 51 ++++++++++++++++++++++++++++
 pkgs/tools/security/grap/default.nix | 51 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/gr/grap/package.nix
 delete mode 100644 pkgs/tools/security/grap/default.nix

diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
new file mode 100644
index 000000000000..7f8d931fbb6a
--- /dev/null
+++ b/pkgs/by-name/gr/grap/package.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchFromGitHub, boost, libseccomp, flex, swig, bison, cmake, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "grap";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "QuoSecGmbH";
+    repo = "grap";
+    rev = "v${version}";
+    sha256 = "1fkdi7adfffxg1k4h6r9i69i3wi93s44c1j4cvr69blxsfh0mcnc";
+  };
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    flex
+    python3
+    swig
+  ];
+
+  buildInputs = [
+    boost.all
+    libseccomp
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    "-DPYTHON_SITE_DIR=$out/${python3.sitePackages}"
+    "../src"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/tools/grap-match/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
+    substituteInPlace src/tools/grap/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
+  '';
+
+  meta = with lib; {
+    description = "Define and match graph patterns within binaries";
+    longDescription = ''
+      grap takes patterns and binary files, uses a Casptone-based disassembler to obtain the control flow graphs from the binaries, then matches the patterns against them.
+
+      Patterns are user-defined graphs with instruction conditions ("opcode is xor and arg1 is eax") and repetition conditions (3 identical instructions, basic blocks...).
+    '';
+    homepage = "https://github.com/QuoSecGmbH/grap/";
+    license = licenses.mit;
+    maintainers = [ maintainers.s1341 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
deleted file mode 100644
index 7f8d931fbb6a..000000000000
--- a/pkgs/tools/security/grap/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, boost, libseccomp, flex, swig, bison, cmake, python3 }:
-
-stdenv.mkDerivation rec {
-  pname = "grap";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "QuoSecGmbH";
-    repo = "grap";
-    rev = "v${version}";
-    sha256 = "1fkdi7adfffxg1k4h6r9i69i3wi93s44c1j4cvr69blxsfh0mcnc";
-  };
-
-  nativeBuildInputs = [
-    bison
-    cmake
-    flex
-    python3
-    swig
-  ];
-
-  buildInputs = [
-    boost.all
-    libseccomp
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    "-DPYTHON_SITE_DIR=$out/${python3.sitePackages}"
-    "../src"
-  ];
-
-  postPatch = ''
-    substituteInPlace src/tools/grap-match/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
-    substituteInPlace src/tools/grap/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
-  '';
-
-  meta = with lib; {
-    description = "Define and match graph patterns within binaries";
-    longDescription = ''
-      grap takes patterns and binary files, uses a Casptone-based disassembler to obtain the control flow graphs from the binaries, then matches the patterns against them.
-
-      Patterns are user-defined graphs with instruction conditions ("opcode is xor and arg1 is eax") and repetition conditions (3 identical instructions, basic blocks...).
-    '';
-    homepage = "https://github.com/QuoSecGmbH/grap/";
-    license = licenses.mit;
-    maintainers = [ maintainers.s1341 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8c91ae92e68..749a86030e70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36597,8 +36597,6 @@ with pkgs;
 
   gplates = libsForQt5.callPackage ../applications/science/misc/gplates { };
 
-  grap = callPackage ../tools/security/grap { };
-
   gravit = callPackage ../applications/science/astronomy/gravit { };
 
   golly = callPackage ../applications/science/misc/golly {

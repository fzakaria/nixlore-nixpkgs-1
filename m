From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] splitcode: init at 0.30.0
Date: Sat, 28 Sep 2024 14:18:09 +0000
Message-ID: <345111.patch.42bc59498d6a@nixpkgs.nixlore.dev>
In-Reply-To: <345111@nixpkgs.nixlore.dev>
References: <345111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345111/commits/42bc59498d6a55d9ecc735a9581647f2106a0928
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splitcode/add-stdint.patch | 12 ++++++
 pkgs/by-name/sp/splitcode/package.nix      | 47 ++++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/sp/splitcode/add-stdint.patch
 create mode 100644 pkgs/by-name/sp/splitcode/package.nix

diff --git a/pkgs/by-name/sp/splitcode/add-stdint.patch b/pkgs/by-name/sp/splitcode/add-stdint.patch
new file mode 100644
index 000000000000..e502856b5596
--- /dev/null
+++ b/pkgs/by-name/sp/splitcode/add-stdint.patch
@@ -0,0 +1,12 @@
+diff --git a/src/SplitCode.h b/src/SplitCode.h
+index 45c199c..fb05250 100644
+--- a/src/SplitCode.h
++++ b/src/SplitCode.h
+@@ -18,6 +18,7 @@
+ #include <stack>
+ #include <cmath>
+ #include <iomanip>
++#include <cstdint>
+ 
+ #if defined(_MSVC_LANG)
+ #define SPLITCODE_CPP_VERSION _MSVC_LANG
diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
new file mode 100644
index 000000000000..a63a9b43681a
--- /dev/null
+++ b/pkgs/by-name/sp/splitcode/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libcxx,
+  zlib,
+}:
+let
+  version = "0.30.0";
+in
+stdenv.mkDerivation {
+  pname = "splitcode";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "pachterlab";
+    repo = "splitcode";
+    rev = "v${version}";
+    hash = "sha256-g38pJFP9uA2P5ktogAPXKgPtsEJn5vtnK5HClqqezmg=";
+  };
+
+  patches = [ ./add-stdint.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libcxx
+    zlib
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    mkdir func_tests
+    cp $src/func_tests/* ./func_tests/
+    bash ./func_tests/runtests.sh
+  '';
+
+  meta = {
+    description = "Tool for flexible, efficient parsing, interpreting, and editing of technical sequences in sequencing reads";
+    homepage = "https://github.com/pachterlab/splitcode";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ zimward ];
+    mainProgram = "splitcode";
+  };
+}

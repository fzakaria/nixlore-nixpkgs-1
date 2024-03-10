From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quickjs: migrate to by-name
Date: Sun, 10 Mar 2024 09:33:34 +0000
Message-ID: <294684.patch.82b895e2385f@nixpkgs.nixlore.dev>
In-Reply-To: <294684@nixpkgs.nixlore.dev>
References: <294684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294684/commits/82b895e2385fcc11f1d70c73c88031832dd337e2
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjs/package.nix           | 62 +++++++++++++++++++
 .../interpreters/quickjs/default.nix          | 62 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/qu/quickjs/package.nix
 delete mode 100644 pkgs/development/interpreters/quickjs/default.nix

diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
new file mode 100644
index 000000000000..040516d6ba79
--- /dev/null
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchurl
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "quickjs";
+  version = "2024-01-13";
+
+  src = fetchurl {
+    url = "https://bellard.org/quickjs/quickjs-${version}.tar.xz";
+    hash = "sha256-PEv4+JW/pUvrSGyNEhgRJ3Hs/FrDvhA2hR70FWghLgM=";
+  };
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace Makefile --replace "CONFIG_LTO=y" ""
+  '';
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    texinfo
+  ];
+
+  postBuild = ''
+    (cd doc
+     makeinfo *texi)
+  '';
+
+  postInstall = ''
+    (cd doc
+     install -Dt $out/share/doc *texi *info)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    PATH="$out/bin:$PATH"
+
+    # Programs exit with code 1 when testing help, so grep for a string
+    set +o pipefail
+    qjs     --help 2>&1 | grep "QuickJS version"
+    qjscalc --help 2>&1 | grep "QuickJS version"
+    set -o pipefail
+
+    temp=$(mktemp).js
+    echo "console.log('Output from compiled program');" > "$temp"
+    set -o verbose
+    out=$(mktemp) && qjsc         -o "$out" "$temp" && "$out" | grep -q "Output from compiled program"
+    out=$(mktemp) && qjsc   -flto -o "$out" "$temp" && "$out" | grep -q "Output from compiled program"
+  '';
+
+  meta = with lib; {
+    description = "A small and embeddable Javascript engine";
+    homepage = "https://bellard.org/quickjs/";
+    maintainers = with maintainers; [ stesie AndersonTorres ];
+    platforms = platforms.unix;
+    license = licenses.mit;
+    mainProgram = "qjs";
+  };
+}
diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
deleted file mode 100644
index 040516d6ba79..000000000000
--- a/pkgs/development/interpreters/quickjs/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "quickjs";
-  version = "2024-01-13";
-
-  src = fetchurl {
-    url = "https://bellard.org/quickjs/quickjs-${version}.tar.xz";
-    hash = "sha256-PEv4+JW/pUvrSGyNEhgRJ3Hs/FrDvhA2hR70FWghLgM=";
-  };
-
-  postPatch = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace Makefile --replace "CONFIG_LTO=y" ""
-  '';
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    texinfo
-  ];
-
-  postBuild = ''
-    (cd doc
-     makeinfo *texi)
-  '';
-
-  postInstall = ''
-    (cd doc
-     install -Dt $out/share/doc *texi *info)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    PATH="$out/bin:$PATH"
-
-    # Programs exit with code 1 when testing help, so grep for a string
-    set +o pipefail
-    qjs     --help 2>&1 | grep "QuickJS version"
-    qjscalc --help 2>&1 | grep "QuickJS version"
-    set -o pipefail
-
-    temp=$(mktemp).js
-    echo "console.log('Output from compiled program');" > "$temp"
-    set -o verbose
-    out=$(mktemp) && qjsc         -o "$out" "$temp" && "$out" | grep -q "Output from compiled program"
-    out=$(mktemp) && qjsc   -flto -o "$out" "$temp" && "$out" | grep -q "Output from compiled program"
-  '';
-
-  meta = with lib; {
-    description = "A small and embeddable Javascript engine";
-    homepage = "https://bellard.org/quickjs/";
-    maintainers = with maintainers; [ stesie AndersonTorres ];
-    platforms = platforms.unix;
-    license = licenses.mit;
-    mainProgram = "qjs";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae6de2f99b33..d0ee35fca9d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12461,8 +12461,6 @@ with pkgs;
 
   quickfix = callPackage ../development/libraries/quickfix { };
 
-  quickjs = callPackage ../development/interpreters/quickjs { };
-
   quickserve = callPackage ../tools/networking/quickserve { };
 
   quictls = callPackage ../development/libraries/quictls { };

From: "RobWalt" <robwalter96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] energyplus: init at 24.1.0
Date: Fri, 26 Apr 2024 13:01:16 +0000
Message-ID: <306971.patch.b2caf519c09c@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971/commits/b2caf519c09c6d18485b2eff247ac943b02e4dda
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                       |  5 +++
 pkgs/by-name/en/energyplus/package.nix | 51 ++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/en/energyplus/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 67744b499d8a..c51222f7b89b 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -469,6 +469,11 @@ lib.mapAttrs mkLicense ({
     free = false;
   };
 
+  energyplus = {
+    fullName = "EnergyPlus License";
+    url = "https://github.com/NREL/EnergyPlus/blob/develop/LICENSE.txt";
+  };
+
   epl10 = {
     spdxId = "EPL-1.0";
     fullName = "Eclipse Public License 1.0";
diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
new file mode 100644
index 000000000000..98b9b2ecaee6
--- /dev/null
+++ b/pkgs/by-name/en/energyplus/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+stdenv.mkDerivation rec {
+  pname = "energyplus";
+  version = "24.1.0";
+
+  src = fetchFromGitHub {
+    owner = "NREL";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-g8lWijcZvNkFclSiStU+7HWfm+F8LobP2kIJNV6zczE=";
+  };
+
+  buildInputs = [
+    cmake
+    python3
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+    export SRC=$(pwd)
+
+    cd $out
+    cmake $SRC
+
+    cd $SRC
+    make -j 32
+
+    mkdir -p $out/lib
+    cp -R $SRC/Products/* $out/lib
+
+    mkdir -p $out/bin
+    cp $out/lib/"${pname}-${version}" $out/bin/energyplus
+  '';
+
+  # It might be desirable to do the fixup. According to the error message this would probably involve ${removeReferencesTo}/bin/remove-references-to ?
+  dontFixup = true;
+
+  meta = with lib; {
+    description = "EnergyPlus™ is a whole building energy simulation program that engineers, architects, and researchers use to model both energy consumption and water use in buildings. ";
+    homepage = "https://github.com/NREL/EnergyPlus";
+    license = licenses.energyplus;
+    mainProgram = "energyplus";
+    maintainers = with maintainers; [ robwalt ];
+  };
+}

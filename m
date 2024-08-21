From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] microcodeAmd-platomav -> microcode-amd-platomav: also add an alias
Date: Wed, 21 Aug 2024 14:14:24 +0000
Message-ID: <336331.patch.11dc1082c455@nixpkgs.nixlore.dev>
In-Reply-To: <336331@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331/commits/11dc1082c455d5cd872e9931c300140f14855107
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/microcode-amd-platomav/package.nix     | 83 +++++++++++++++++++
 .../mi/microcodeAmd-platomav/package.nix      | 83 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 84 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/mi/microcode-amd-platomav/package.nix
 delete mode 100644 pkgs/by-name/mi/microcodeAmd-platomav/package.nix

diff --git a/pkgs/by-name/mi/microcode-amd-platomav/package.nix b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
new file mode 100644
index 000000000000..294faf912b5a
--- /dev/null
+++ b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+
+  amd-ucodegen,
+  microcode-amd,
+  libarchive,
+
+  nix-update-script,
+
+  # CPU families to include in the final image
+  # The decimal number of the CPU family can be optained with
+  # `cat /proc/cpuinfo | grep family`
+  # See also https://en.wikipedia.org/wiki/List_of_AMD_CPU_microarchitectures#Nomenclature
+  withFamily15h ? true, # Decimal 21
+  withFamily16h ? true, # Decimal 22
+  withFamily17h ? true, # Decimal 23
+  withFamily19h ? true, # Decimal 25
+  withFamily1Ah ? true, # Decimal 26
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "microcode-amd-platomav";
+  version = "0-unstable-2025-10-04";
+
+  src = fetchFromGitHub {
+    owner = "platomav";
+    repo = "CPUMicrocodes";
+    rev = "ae2c33ecd7a5855a743b360a05bc984911d16957";
+    hash = "sha256-HMq/XjTY/Dmjzufho8dw8bL/2iMlcIZEUcJI84o6/no=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    amd-ucodegen
+    libarchive
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+  ''
+  + lib.optionalString withFamily15h ''
+    amd-ucodegen AMD/cpu??6??F??_*
+  ''
+  + lib.optionalString withFamily16h ''
+    amd-ucodegen AMD/cpu??7??F??_*
+  ''
+  + lib.optionalString withFamily17h ''
+    amd-ucodegen AMD/cpu??8??F??_*
+  ''
+  + lib.optionalString withFamily19h ''
+    amd-ucodegen AMD/cpu??A??F??_*
+  ''
+  + lib.optionalString withFamily1Ah ''
+    amd-ucodegen AMD/cpu??B??F??_*
+  ''
+  + ''
+
+    # Similar to microcodeAmd package
+    mkdir -p kernel/x86/microcode
+    find ./ -name microcode_amd\*.bin -print0 | sort -z |\
+      xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
+
+    runHook postBuild
+  '';
+
+  inherit (microcode-amd) installPhase;
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    description = "Microcode update image for AMD CPUs from platomav's github";
+    homepage = "https://github.com/platomav/CPUMicrocodes";
+    license = lib.licenses.unfreeRedistributableFirmware;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ d-brasher ];
+  };
+})
diff --git a/pkgs/by-name/mi/microcodeAmd-platomav/package.nix b/pkgs/by-name/mi/microcodeAmd-platomav/package.nix
deleted file mode 100644
index 4f0390be32ba..000000000000
--- a/pkgs/by-name/mi/microcodeAmd-platomav/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-
-  amd-ucodegen,
-  microcode-amd,
-  libarchive,
-
-  nix-update-script,
-
-  # CPU families to include in the final image
-  # The decimal number of the CPU family can be optained with
-  # `cat /proc/cpuinfo | grep family`
-  # See also https://en.wikipedia.org/wiki/List_of_AMD_CPU_microarchitectures#Nomenclature
-  withFamily15h ? true, # Decimal 21
-  withFamily16h ? true, # Decimal 22
-  withFamily17h ? true, # Decimal 23
-  withFamily19h ? true, # Decimal 25
-  withFamily1Ah ? true, # Decimal 26
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "microcodeAmd-platomav";
-  version = "0-unstable-2025-10-04";
-
-  src = fetchFromGitHub {
-    owner = "platomav";
-    repo = "CPUMicrocodes";
-    rev = "ae2c33ecd7a5855a743b360a05bc984911d16957";
-    hash = "sha256-HMq/XjTY/Dmjzufho8dw8bL/2iMlcIZEUcJI84o6/no=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    amd-ucodegen
-    libarchive
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-  ''
-  + lib.optionalString withFamily15h ''
-    amd-ucodegen AMD/cpu??6??F??_*
-  ''
-  + lib.optionalString withFamily16h ''
-    amd-ucodegen AMD/cpu??7??F??_*
-  ''
-  + lib.optionalString withFamily17h ''
-    amd-ucodegen AMD/cpu??8??F??_*
-  ''
-  + lib.optionalString withFamily19h ''
-    amd-ucodegen AMD/cpu??A??F??_*
-  ''
-  + lib.optionalString withFamily1Ah ''
-    amd-ucodegen AMD/cpu??B??F??_*
-  ''
-  + ''
-
-    # Similar to microcodeAmd package
-    mkdir -p kernel/x86/microcode
-    find ./ -name microcode_amd\*.bin -print0 | sort -z |\
-      xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
-
-    runHook postBuild
-  '';
-
-  inherit (microcode-amd) installPhase;
-
-  passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-  };
-
-  meta = {
-    description = "Microcode update image for AMD CPUs from platomav's github";
-    homepage = "https://github.com/platomav/CPUMicrocodes";
-    license = lib.licenses.unfreeRedistributableFirmware;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ d-brasher ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f7633dfb2ee1..3c1087ee0439 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1743,6 +1743,7 @@ mapAliases {
   mhwaveedit = throw "'mkwaveedit' has been removed due to lack of maintenance upstream. Consider using 'audacity' or 'tenacity' instead"; # Added 2024-09-15
   microcodeAmd = microcode-amd; # Added 2024-09-08
   microcodeIntel = microcode-intel; # Added 2024-09-08
+  microcodeAmd-platomav = microcode-amd-platomav; # Added 2025-10-18
   micropad = throw "micropad has been removed, since it was unmaintained and blocked the Electron 27 removal."; # Added 2025-02-24
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
   midori = throw "'midori' original project has been abandonned upstream and the package was broken for a while in nixpkgs"; # Added 2025-05-19

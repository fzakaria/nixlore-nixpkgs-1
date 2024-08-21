From: "d-brasher" <175485311+d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] microcodeAmd-platomav: init at 0-unstable-2025-10-04
Date: Wed, 21 Aug 2024 14:14:23 +0000
Message-ID: <336331.patch.83dc4a945b3c@nixpkgs.nixlore.dev>
In-Reply-To: <336331@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331/commits/83dc4a945b3cecd1ff9041822ac07920ef031938
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/microcodeAmd-platomav/package.nix      | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/mi/microcodeAmd-platomav/package.nix

diff --git a/pkgs/by-name/mi/microcodeAmd-platomav/package.nix b/pkgs/by-name/mi/microcodeAmd-platomav/package.nix
new file mode 100644
index 000000000000..4f0390be32ba
--- /dev/null
+++ b/pkgs/by-name/mi/microcodeAmd-platomav/package.nix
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
+  pname = "microcodeAmd-platomav";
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

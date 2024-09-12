From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qubes-seabios: init at 4.2.0
Date: Thu, 12 Sep 2024 18:29:58 +0000
Message-ID: <341429.patch.1ccc5b539f3e@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429/commits/1ccc5b539f3ef26f3f6465511b2048fbca9fe02d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/qu/qubes-seabios/package.nix | 123 ++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-seabios/package.nix

diff --git a/pkgs/by-name/qu/qubes-seabios/package.nix b/pkgs/by-name/qu/qubes-seabios/package.nix
new file mode 100644
index 000000000000..79751e550c68
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-seabios/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  seabios,
+}:
+let
+  inherit (lib) concatStringsSep map;
+
+  version = "4.2.0";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-seabios";
+    rev = "refs/tags/R${version}";
+    hash = "sha256-KEvdQ0VLJSnLRNuzMBWY0LFp9CN1EKq3K2v8Ud/vojc=";
+  };
+  mkBios =
+    {
+      config,
+      target ? "",
+      outBin,
+      name,
+    }:
+    stdenv.mkDerivation {
+      inherit version;
+      inherit (seabios) src;
+      pname = "qubes-seabios-${name}";
+
+      nativeBuildInputs = [
+        python3
+      ];
+      buildPhase = ''
+        mkdir binaries
+
+        cp ${src}/${config} .config
+        make oldnoconfig
+        make V=1 ${target}
+      '';
+      installPhase = ''
+        mkdir $out
+        ls out
+        cp out/${outBin} $out/${name}
+      '';
+    };
+  mkVgaBios =
+    name:
+    mkBios {
+      config = "config.vga-${name}";
+      outBin = "vgabios.bin";
+      name = "vgabios-${name}.bin";
+      target = "out/vgabios.bin";
+    };
+  # For me the build is breaking if trying to build all packages in the same derivation,
+  # they are conflicting somehow. Building everything by itself, and then combining into a single dir.
+  seabioses = concatStringsSep "," [
+    (mkBios {
+      config = "config.seabios-128k";
+      outBin = "bios.bin";
+      name = "bios.bin";
+    })
+    (mkBios {
+      config = "config.seabios-256k";
+      outBin = "bios.bin";
+      name = "bios-256k.bin";
+    })
+    (mkBios {
+      config = "config.csm";
+      outBin = "Csm16.bin";
+      name = "bios-csm.bin";
+    })
+    (mkBios {
+      config = "config.coreboot";
+      outBin = "bios.bin.elf";
+      name = "bios-coreboot.bin";
+    })
+    (mkBios {
+      config = "config.seabios-microvm";
+      outBin = "bios.bin";
+      name = "bios-microvm.bin";
+    })
+  ];
+  # Probably we don't need all of those... Building for completeness.
+  seavgabioses = concatStringsSep "," (
+    map mkVgaBios [
+      "bochs-display"
+      "cirrus"
+      "isavga"
+      "qxl"
+      "stdvga"
+      "ramfb"
+      "vmware"
+      "virtio"
+      "ati"
+    ]
+  );
+
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "qubes-seabios";
+  inherit version;
+  unpackPhase = "true";
+  installPhase = ''
+    mkdir -p $out/share/{seabios,seavgabios}
+    cp {${seabioses}}/*.bin $out/share/seabios
+    cp {${seavgabioses}}/*.bin $out/share/seavgabios
+  '';
+  passthru.firmware = "${finalAttrs.finalPackage}/share/seabios/bios-256k.bin";
+  meta = {
+    inherit (seabios.meta) license mainProgram platforms;
+    description = "Qubes component: `seabios`";
+    longDescription = ''
+      Qubes OS' modified version of the SeaBIOS virtual machine firmware.
+    '';
+    homepage = "https://qubes-os.org";
+    downloadPage = "https://github.com/QubesOS/qubes-seabios";
+    maintainers = with lib.maintainers; [
+      lach
+      sigmasquadron
+    ];
+  };
+})

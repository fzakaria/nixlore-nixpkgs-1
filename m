From: "SergejIsbrecht" <SergejIsbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: agi: fails to load `swt`
Date: Mon, 19 May 2025 18:39:43 +0000
Message-ID: <376697.c2891957810@nixpkgs.nixlore.dev>
In-Reply-To: <376697@nixpkgs.nixlore.dev>
References: <376697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376697#issuecomment-2891957810
X-GitHub-Login: SergejIsbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to use JRE for some weird reason. I came up with this solution, which also solves problems with GAPIS not running on older Linux configurations (https://github.com/google/agi/issues/1415)

flake.nix
```nix
{
  description = ''
        Nix flake for Android GPU Inspector (AGI) -- v3.3.3
 
        This flake patches the AGI v3.3.3 for Linux OS's with old GLIBC / GCC configurations, because AGI is compiled against a modern GCC / GLIBC.
 
        Use `nix develop` to start the shell, which downloads AGI and ANGLE APK
 
        Commands in the shell:
        + `adb` -- Android default tooling to connect to a device
        + `install` -- installs the ANGLE APK on a connected device (adb connect required & remount)
        + `agi` -- start the application
    '';
 
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-24.11";
  };
 
  outputs = { self, nixpkgs }:
  let
    angle_apk_name = "angle-arm_64.apk";
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    packages.${system} = {
      default = pkgs.mkShell.override {
        # stdenv = pkgs.stdenvNoCC;
      } {
        name = "agi-shell-env";
 
        buildInputs = [
          # pkgs.glibc
          # pkgs.gcc13
 
          # IMPORTANT TO USE THE JRE, or it will fail with an Unsatisfied
          # SWT OS.java Error: Failed to load swt-pi3, loading swt-pi4 as fallback.
          # Exception in thread "main" java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
          #     no swt-pi4-gtk-4952r11 in java.library.path: [/home/user1234/.swt/lib/linux/x86_64/]
          #     no swt-pi4-gtk in java.library.path: [/home/user1234/.swt/lib/linux/x86_64/]
          #     no swt-pi4 in java.library.path: [/home/user1234/.swt/lib/linux/x86_64/]
          #     Can't load library: /home/user1234/Downloads/agi-3.3.3-linux/agi/?/.swt/lib/linux/x86_64/libswt-pi4-gtk-4952r11.so
          #     Can't load library: /home/user1234/Downloads/agi-3.3.3-linux/agi/?/.swt/lib/linux/x86_64/libswt-pi4-gtk.so
          #     Can't load library: /home/user1234/Downloads/agi-3.3.3-linux/agi/?/.swt/lib/linux/x86_64/libswt-pi4.so
          pkgs.temurin-jre-bin-11
          pkgs.gtk3
          # adb
          pkgs.android-tools
          # encapsulate application from the host
          pkgs.bubblewrap
          pkgs.scrcpy
        ];
 
        # Environment setup
        shellHook = ''
          # Set environment variables
          export AGI_DIR=${self.packages.${system}.agi-bootstrap}/agi
          export AGI_ANGLE_APK=${self.packages.${system}.angle-bootstrap}/${angle_apk_name}
          export BWRAP="${pkgs.bubblewrap}/bin/bwrap"
          export ADB=${pkgs.android-tools}/bin/adb
 
          alias setup_device='adb root && adb shell pm list users && adb shell setenforce 0'
          alias install="adb install --force-queryable -r -g $AGI_ANGLE_APK"
 
          alias agi='$BWRAP \
            --die-with-parent \
            --dev /dev \
            --proc /proc \
            --bind /home/$USER/ /home/$USER/ \
            --bind /tmp /tmp \
            --bind /etc/resolv.conf /etc/resolv.conf \
            --bind /etc/hosts /etc/hosts \
            --ro-bind ${pkgs.glibc}/lib /lib \
            --ro-bind ${pkgs.glibc}/lib64 /lib64 \
            --ro-bind ${pkgs.gcc.cc.lib}/lib /usr/lib \
            --ro-bind ${pkgs.gtk3}/lib /usr/lib \
            --ro-bind /var /var \
            --ro-bind /run/user/$UID/ /run/user/$UID/ \
            --ro-bind /nix/store /nix/store \
            --ro-bind /etc/fonts/ /etc/fonts/ \
            --setenv JAVA_HOME ${pkgs.temurin-jre-bin-11} \
            --setenv LD_LIBRARY_PATH ${pkgs.gcc.cc.lib}/lib:${pkgs.glibc}/lib:${pkgs.gtk3}/lib \
            $AGI_DIR/agi --verbose-startup --adb $ADB'
        '';
      };
 
      angle-bootstrap = pkgs.stdenv.mkDerivation {
        name = "agi-angle-apk-103.0.5024.0";
        src = pkgs.fetchurl {
          url = "https://agi-angle.storage.googleapis.com/103.0.5024.0/17154_angle-arm_64.apk";
          sha256 = "9e76e1311b5c021d87155189e520485ebbe399d7cb20de546ba21e7e606eec17";
        };
 
        buildInputs = [ ];
 
        unpackPhase = "true";
        buildPhase = "true";
 
        installPhase = ''
          # Copy the APK file to the output directory
          mkdir -p $out
          cp $src $out/${angle_apk_name}
        '';
      };
 
      agi-bootstrap = pkgs.stdenv.mkDerivation {
        name = "agi-3.3.3-linux";
        src = pkgs.fetchurl {
          url = "https://github.com/google/agi/releases/download/v3.3.3/agi-3.3.3-linux.zip";
          sha256 = "972ef21a68608f173117054dd1db6337826bee0abd55b4bc09d9496360b6d3a1";
        };
 
        buildInputs = [ pkgs.unzip ];
 
        unpackPhase = ''
          mkdir -p $out
          unzip $src -d $out
        '';
 
        buildPhase = "true";
        installPhase = ''
          echo "AGI setup complete."
        '';
      };
    };
  };
}
```

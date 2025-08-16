From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Sat, 16 Aug 2025 17:20:45 +0000
Message-ID: <423343.c3193799362@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3193799362
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default picoscope application (as is defined in https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/pi/picoscope/package.nix#L164) crashes like you said. I added this flake.nix, which starts the GUI, but fails to detect my 3000 picoscope hardware:

https://github.com/user-attachments/assets/776bfc7e-e1d7-4f62-9a80-3c0e1ce786c0

I used this flake.nix:
```
{
  description = "PicoScope 7 packaged from PicoTech DEBs (with all *a drivers)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          permittedInsecurePackages = [ "openssl-1.1.1w" ];
        };
      };

      fetchDeb = { url, sha256 }: pkgs.fetchurl { inherit url sha256; };

      debs = [
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/p/picoscope/picoscope_7.1.50-1r5777_amd64.deb";
          sha256 = "08b1sbj9zf0rnk92z9b727jy6w3pps8f25fn4gibxyc14k8036gq";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libpicoipp/libpicoipp_1.4.0-4r161_amd64.deb";
          sha256 = "07gy1yqqchjnpq27jqx4vlpnphr3rp0fl86nza8vm32fgypz112a";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libpicocv/libpicocv_1.1.40-beta2r340_amd64.deb";
          sha256 = "1hm7xjajivlybhvfxfaijaxflcy5rw9yjv2pprk0vw7c6g2xz54s";
        })

        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libpsospa/libpsospa_1.0.122-0r5688_amd64.deb";
          sha256 = "1ndvv9qzkiq9xi59hngrs2js9zl9f85jwcg8lihdqb0qly1ddvqh";
        })

        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps2000a/libps2000a_2.2.150-5r6523_amd64.deb";
          sha256 = "14si50v52xliignbsan8xyc7ga8pdsdv4w2yhaza8a8f675wmq6c";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps3000/libps3000_4.0.146-3r6147_amd64.deb";
          sha256 = "0bk3k3fafc2bbqrf7ik4khkfh17b9yr9jkk2hzi0a7mv2qf6pk3c";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps3000a/libps3000a_2.1.150-6r7532_amd64.deb";
          sha256 = "0qs9m7g4qd70n9d8a2pk066gj4xcy2ansjr3dqv9sgwn1vps3rzr";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps4000a/libps4000a_2.2.176-2r7647_amd64.deb";
          sha256 = "118gi949y31k7vd4zddadk5k4ssa05wqd3ym5b2djz2k0ik8n9i1";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps5000a/libps5000a_2.2.7-5r5057_amd64.deb";
          sha256 = "1yd907wihmva6n9f3c0pg72xraayzn37sikaqkkkc8c1c3b5msbb";
        })
        (fetchDeb {
          url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps6000a/libps6000a_2.0.152-0r155_amd64.deb";
          sha256 = "0pabik0m29l4kmhav9hdcc1inaqw42wacj5lr79j8n0z4sbsnkl1";
        })
      ];
    in {
      packages.${system}.picoscope = pkgs.stdenv.mkDerivation {
        pname = "picoscope";
        version = "7.1.50";

        srcs = debs;

        nativeBuildInputs = [ pkgs.dpkg pkgs.patchelf pkgs.makeWrapper ];

        buildInputs = with pkgs; [
          icu
          openssl_1_1
          glibc
          gcc-unwrapped.lib
          gtk3
          stdenv.cc.cc.lib
          libusb1
          systemdMinimal
          libcap
          lttng-ust
          libunwind
        ];

        unpackPhase = ''
          for src in $srcs; do
            dpkg-deb -x "$src" .
          done
        '';

        installPhase = ''
          mkdir -p $out/opt/picoscope
          cp -r opt/picoscope/* $out/opt/picoscope/

          chmod +x $out/opt/picoscope/lib/PicoScope.GTK || true
          chmod +x $out/opt/picoscope/lib/*.so* || true

          rpath="$out/opt/picoscope/lib:${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.openssl_1_1}/lib:${pkgs.libusb1}/lib:${pkgs.systemdMinimal}/lib:${pkgs.libcap}/lib:${pkgs.lttng-ust}/lib:${pkgs.libunwind}/lib"

          ${pkgs.patchelf}/bin/patchelf \
            --set-interpreter ${pkgs.glibc.out}/lib/ld-linux-x86-64.so.2 \
            --set-rpath "$rpath" \
            $out/opt/picoscope/lib/PicoScope.GTK

          find $out/opt/picoscope/lib -type f -name "*.so*" -exec \
            ${pkgs.patchelf}/bin/patchelf --force-rpath --set-rpath "$rpath" {} \;

          mkdir -p $out/bin
          makeWrapper $out/opt/picoscope/lib/PicoScope.GTK $out/bin/picoscope \
            --set LD_LIBRARY_PATH "$out/opt/picoscope/lib:${pkgs.lib.makeLibraryPath [
              pkgs.icu
              pkgs.openssl_1_1
              pkgs.gcc-unwrapped.lib
              pkgs.glibc
              pkgs.gtk3
              pkgs.stdenv.cc.cc.lib
              pkgs.libusb1
              pkgs.systemdMinimal
              pkgs.libcap
              pkgs.lttng-ust
              pkgs.libunwind
            ]}"
        '';

        meta = with pkgs.lib; {
          description = "PicoScope 7 from PicoTech DEBs (ps2000a/3000a/4000a/5000a/6000a + psospa)";
          license = licenses.unfree;
          platforms = [ "x86_64-linux" ];
        };
      };

      defaultPackage.${system} = self.packages.${system}.picoscope;
    };
}

```
Then build and run like this:
```
NIXPKGS_ALLOW_INSECURE=1 nix build .#picoscope --impure
./result/bin/picoscope
```
The ./result/bin/picoscope script will start PicoScope.GTK binary.
```
# cat ./result/bin/picoscope
#! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/wpjmnya1ygh2i1z247idby154rjsbyyx-icu4c-76.1/lib:/nix/store/9lkw6xwg4man4zm98yzr3n7kiasmfb07-openssl-1.1.1w/lib:/nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib:/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib:/nix/store/j9x63rkvf4jzkshacpzabvi6xhdj87by-gtk+3-3.24.49/lib:/nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib'
exec "/nix/store/gnlw77fmfga16m3nqfrkf16vzgxfmjcx-picoscope-7.1.50/opt/picoscope/lib/PicoScope.GTK"  "$@"


# ldd /nix/store/gnlw77fmfga16m3nqfrkf16vzgxfmjcx-picoscope-7.1.50/opt/picoscope/lib/PicoScope.GTK
        linux-vdso.so.1 (0x00007f307d811000)
        libdl.so.2 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libdl.so.2 (0x00007f307d806000)
        librt.so.1 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/librt.so.1 (0x00007f307d801000)
        libgcc_s.so.1 => /nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007f307d7d3000)
        libpthread.so.0 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libpthread.so.0 (0x00007f307d7ce000)
        libstdc++.so.6 => /nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib/libstdc++.so.6 (0x00007f3072800000)
        libm.so.6 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libm.so.6 (0x00007f3072b17000)
        libc.so.6 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libc.so.6 (0x00007f3072400000)
        /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f307d813000)

```
If I install picoscope on Ubuntu VM using KVM/qemu (and passthrough picoscope USB to the guest), everything works as expected. On Ubuntu we execute picoscope, which also starts PicoScope.GTK binary:
```
(base) user@ubuntu24-04:~$ whereis picoscope 
picoscope: /usr/bin/picoscope /opt/picoscope/bin/picoscope
(base) user@ubuntu24-04:~$ cat /opt/picoscope/bin/picoscope
#!/bin/bash
if [ "x" != "x""$MSG" ];
then
    if [ -x /usr/bin/notify-send ];
    then
        ICON=""
        if [ -e /opt/picoscope/share/picoscope.png ];
        then
            ICON=" --icon=/opt/picoscope/picoscope.png"
        fi
        /usr/bin/notify-send $ICON -t 0 -u normal -a picoscope "$MSG"
    else
        echo "$MSG" 1>&2
    fi
    exit 1
fi

/opt/picoscope/lib/PicoScope.GTK $@ 2>&1 >/dev/null 2>&1 >/dev/null
(base) user@ubuntu24-04:~$ ldd /opt/picoscope/lib/PicoScope.GTK
	linux-vdso.so.1 (0x000070bfc7d0a000)
	libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x000070bfc7cee000)
	librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x000070bfc7ce9000)
	libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x000070bfc7cbb000)
	libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x000070bfc7cb6000)
	libstdc++.so.6 => /lib/x86_64-linux-gnu/libstdc++.so.6 (0x000070bfc6c00000)
	libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x000070bfc7bcb000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x000070bfc6800000)
	/lib64/ld-linux-x86-64.so.2 (0x000070bfc7d0c000)
(base) user@ubuntu24-04:~$ /opt/picoscope/lib/PicoScope.GTK
```
You can see it's working on Ubuntu VM:

https://github.com/user-attachments/assets/33dce648-d61a-44a5-b2a8-8bf7f295a760

The so files on Ubuntu are installed in the same directory /opt/picoscope/lib where the PicoScope.GTK binary is.

https://github.com/user-attachments/assets/30e088af-ee5c-4e44-a7b2-73da295bcc00

On Ubuntu it finds the libps3000a.so library in /opt/picoscope/lib/ directory:

https://github.com/user-attachments/assets/0506ad12-5e10-4ca9-99f1-20d6452a017c

On Nixos it finds the libps3000a.so file, but is unable to use it or something:

https://github.com/user-attachments/assets/ee2f23c1-27be-4acc-b164-3011a2f6364b

Ubuntu uses same versions of libraries

https://github.com/user-attachments/assets/044a9241-65e9-4b3d-afb2-92938072f389

In ubuntu it starts with /opt/picoscope/lib/libpsospa.so and then calls /opt/picoscope/lib/libps3000a.so, while on Nixos only libpsospa.so is loaded.

https://github.com/user-attachments/assets/fddffcdb-e5ea-457e-9256-4fb98a19b016

@martinfarnan do you have any ideas why it's not detecting the actual hardware being plugged into the USB port?

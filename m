From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Sat, 16 Aug 2025 19:24:57 +0000
Message-ID: <423343.c3193861133@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3193861133
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinfarnan I debugged why it was not working and this flake.nix fixes everything; my picoscope is not detected and working fine.
```
{
  description = "PicoScope 7 packaged from PicoTech DEBs (minimal runtime)";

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

      # Core runtime we actually need
      extraLibs = [
        pkgs.stdenv.cc.cc.lib
        pkgs.glibc
        pkgs.icu
        pkgs.gtk3
        pkgs.gdk-pixbuf
        pkgs.librsvg
        pkgs.libusb1
        pkgs.systemdMinimal
        pkgs.libcap
        pkgs.tbb
        pkgs.openssl_1_1
      ];

      mkLibPath = pkgs.lib.makeLibraryPath extraLibs;
      mkRpath   = "${mkLibPath}:\$ORIGIN:\$ORIGIN/..";
      gdkLoadersCache = "${pkgs.gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache";
    in {
      packages.${system}.picoscope = pkgs.stdenv.mkDerivation {
        pname = "picoscope";
        version = "7.1.50";

        srcs = [
          (pkgs.fetchurl {
            url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libpicoipp/libpicoipp_1.4.0-4r161_amd64.deb";
            sha256 = "07gy1yqqchjnpq27jqx4vlpnphr3rp0fl86nza8vm32fgypz112a";
          })
          (pkgs.fetchurl {
            url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libpicocv/libpicocv_1.1.40-beta2r340_amd64.deb";
            sha256 = "1hm7xjajivlybhvfxfaijaxflcy5rw9yjv2pprk0vw7c6g2xz54s";
          })
          (pkgs.fetchurl {
            url = "https://labs.picotech.com/picoscope7/debian/pool/main/p/picoscope/picoscope_7.1.50-1r5777_amd64.deb";
            sha256 = "08b1sbj9zf0rnk92z9b727jy6w3pps8f25fn4gibxyc14k8036gq";
          })
          (pkgs.fetchurl {
            url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libps3000a/libps3000a_2.1.150-6r7532_amd64.deb";
            sha256 = "0qs9m7g4qd70n9d8a2pk066gj4xcy2ansjr3dqv9sgwn1vps3rzr";
          })
          (pkgs.fetchurl {
            url = "https://labs.picotech.com/picoscope7/debian/pool/main/libp/libpsospa/libpsospa_1.0.122-0r5688_amd64.deb";
            sha256 = "1ndvv9qzkiq9xi59hngrs2js9zl9f85jwcg8lihdqb0qly1ddvqh";
          })
        ];

        nativeBuildInputs = [ pkgs.dpkg pkgs.patchelf pkgs.makeWrapper ];
        buildInputs = extraLibs;

        unpackPhase = ''
          for s in $srcs; do dpkg-deb -x "$s" .; done
        '';

        installPhase = ''
          mkdir -p $out/opt/picoscope
          cp -r opt/picoscope/* $out/opt/picoscope/
          chmod +x $out/opt/picoscope/lib/PicoScope.GTK

          # Patch all ELF files to prefer Pico libs then our curated runtime
          # Set dynamic loader to Nix's glibc ld.so
          # Use rpath that searches pico's own lib dir first, then nix libs (mkpath)
          find $out/opt/picoscope -type f -exec file {} \; | awk -F: '/ELF/ {print $1}' > elfs.txt
          while read -r f; do
            ${pkgs.patchelf}/bin/patchelf \
              --set-interpreter ${pkgs.glibc.out}/lib/ld-linux-x86-64.so.2 \
              --force-rpath --set-rpath "$out/opt/picoscope/lib:${mkRpath}" "$f" || true
          done < elfs.txt

          # LD_LIBRARY_PATH: not strictly needed for the main exe (rpath already covers it), but required for dlopened plugins that ignore rpath or use absolute sonames.
          # GDK_PIXBUF_MODULE_FILE: points gdk-pixbuf to Nix’s loader cache so image loaders (gif/svg/png) come from our matched version, not the host. This fixes the “g_module_*” symbol errors.
          # GIO_MODULE_DIR: restricts GIO to GLib’s core modules only (no dconf/gvfs host bleed-through).
          # SSL_CERT_DIR/SSL_CERT_FILE: Gives OpenSSL a known CA bundle so any HTTPS inside the app works without querying host paths.
          mkdir -p $out/bin
          makeWrapper $out/opt/picoscope/lib/PicoScope.GTK $out/bin/picoscope \
            --set LD_LIBRARY_PATH "$out/opt/picoscope/lib:${mkLibPath}" \
            --set GDK_PIXBUF_MODULE_FILE "${gdkLoadersCache}" \
            --set GIO_MODULE_DIR "${pkgs.glib.out}/lib/gio/modules" \
            --set SSL_CERT_DIR "${pkgs.cacert}/etc/ssl/certs" \
            --set SSL_CERT_FILE "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
        '';

        meta = with pkgs.lib; {
          description = "PicoScope 7 (minimal, Ubuntu-like runtime)";
          license = licenses.unfree;
          platforms = [ "x86_64-linux" ];
        };
      };

      defaultPackage.${system} = self.packages.${system}.picoscope;
    };
}

```

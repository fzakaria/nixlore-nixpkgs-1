From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use fingerprint for reader `10a5:9800`
Date: Sat, 01 Mar 2025 10:53:55 +0000
Message-ID: <324624.c2692141032@nixpkgs.nixlore.dev>
In-Reply-To: <324624@nixpkgs.nixlore.dev>
References: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624#issuecomment-2692141032
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My module still works, although I had to download the MR patch and adjust it locally, since it doesn't apply cleanly since then.
Download these 2 files, `default.nix` and `fpcmoh.patch`, to the same folder, I call it `profiles/fprint-fpcmoh/`, and import it from your system:  `imports = [./profiles/fprint-fpcmoh];` 

- [fpcmoh.patch](https://github.com/user-attachments/files/19256321/fpcmoh.txt)

```nix
{pkgs, ...}: let
  fpcbep = pkgs.fetchzip {
    url = "https://download.lenovo.com/pccbbs/mobiles/r1slm01w.zip"; # /mnt/sec/Dev/libfprint-fpcmoh-fpcpeb.zip
    hash = "sha256-/buXlp/WwL16dsdgrmNRxyudmdo9m1HWX0eeaARbI3Q=";
    stripRoot = false;
  };
  overlay = final: prev: {
    libfprint = prev.libfprint.overrideAttrs (attrs: {
      doCheck = false;
      patches =
        (attrs.patches or [])
        ++ [./fpcmoh.patch]; # https://gitlab.freedesktop.org/libfprint/libfprint/-/merge_requests/396
      postPatch =
        (attrs.postPatch or "")
        + ''
          substituteInPlace meson.build \
            --replace-fail "find_library('fpcbep', required: true)" "find_library('fpcbep', required: true, dirs: '$out/lib')"
        '';
      preConfigure =
        (attrs.preConfigure or "")
        + ''
          install -D "${fpcbep}/FPC_driver_linux_27.26.23.39/install_fpc/libfpcbep.so" "$out/lib/libfpcbep.so"
        '';
      postInstall =
        (attrs.postInstall or "")
        + ''
          install -Dm644 "${fpcbep}/FPC_driver_linux_libfprint/install_libfprint/lib/udev/rules.d/60-libfprint-2-device-fpc.rules" "$out/lib/udev/rules.d/60-libfprint-2-device-fpc.rules"
          substituteInPlace "$out/lib/udev/rules.d/70-libfprint-2.rules" --replace-fail "/bin/sh" "${pkgs.runtimeShell}"
        '';
    });
    fprintd = prev.fprintd.overrideAttrs (attrs: {
      doCheck = false;
      nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ attrs.nativeCheckInputs;
    });
  };
in {
  nixpkgs.overlays = [overlay];
  services.fprintd.enable = true;
  services.udev.packages = [pkgs.libfprint];
}
```

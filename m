From: "meutraa" <meutraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sun, 03 Mar 2024 16:53:45 +0000
Message-ID: <279789.c1975228766@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-1975228766
X-GitHub-Login: meutraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I only use the edid firmware file option, not the modeline to edid generator.
>
> Could you show me how you edid firmware option? The example provided does not work.
```
          hardware.display = {
            outputs."DP-1".edid = "edid.bin";
            edid.packages = [
              (pkgs.runCommand "edid" { } ''
                mkdir -p $out/lib/firmware/edid
                base64 -d > "$out/lib/firmware/edid/edid.bin" <<'EOF'
AP///////wBB0P8JAAAAAAAAAQMIAAB46u6Vo1RMmSYPUFQhCACBwIEAgYCVAKnAswABAQEB79wAGPE4QEAwIDoAwA4xAAAaAAAAEAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAkUCAzBARJA/BAMjCQcHgwEAAOMFwwFtGgAAAgcw8AAEYAJLAuYGBQFgSgDlAYuEkAFWXgCgoKApUDAgNQCAaCEAABpvwgCgoKBVUDAgNQCAaCEAABo06YAYcTgzQGwgNQDgDhEAABpHawAY8TgfQDAgOgDADjEAABoAAAAAAAAAz3ASeQAAAwFkXvYCgP8TPwF/gB8AnwUuACAABwDCgQEA/xMXAS+AHwCfBVMAAgAJAG+7AAD/ExcBL4AfAJ8FKAACAAkAStUBAP8OFwEvgB8ANwSGAAIACQCvlAEA/wk/AX+AHwCfBToAAgAEAAAAAAAAAAAAAAAAAAAAAAAAACqQ
                EOF
              '')
            ];
          };
```
Also, if anyone finds this in the future, that is a edid with working 240hz for a samsung odyssey g9 oled using amdgpu.

Which makes the correct kernel parameter.
```
initrd=\efi\nixos\gwsmjgzw4ddcmqsawk4g0v91f487dj9b-initrd-linux-6.7.6-initrd.efi init=/nix/store/w7a8isyl62gpfwa358yc7jynk7zbzwly-nixos-system-samara-24.05.20240226.d5be97c/init amdgpu.seamless=1 splash loglevel=4 drm.edid_firmware=DP-1:edid/edid.bin
```
dmesg doesn't show any relevant information when it loads successfully, I think. But I used to get that it failed to load (because it was compressed) before this PR.

From: "meutraa" <meutraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sat, 30 Mar 2024 12:50:20 +0000
Message-ID: <279789.c2028044123@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2028044123
X-GitHub-Login: meutraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I am trying support-initrd-edid only:
```nix
{
  inputs = { nixpkgs.url = "github:nazarewk/nixpkgs/support-initrd-edid"; };
    
  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations = {
      samara = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({ pkgs, ... }: {
            services.udev.enable = true;
            boot.kernelParams = [ "drm.edid_firmware=DP-1:edid/g9.bin" ];
            hardware.firmware = [
              (pkgs.runCommand "edid" { } ''
                mkdir -p $out/lib/firmware/edid
                base64 -d > "$out/lib/firmware/edid/g9.bin" <<'EOF'
                AP///////wBB0P8JAAAAAAAAAQMIAAB46u6Vo1RMmSYPUFQhCACBwIEAgYCVAKnAswABAQEB79wAGPE4QEAwIDoAwA4xAAAaAAAAEAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAkUCAzBARJA/BAMjCQcHgwEAAOMFwwFtGgAAAgcw8AAEYAJLAuYGBQFgSgDlAYuEkAFWXgCgoKApUDAgNQCAaCEAABpvwgCgoKBVUDAgNQCAaCEAABo06YAYcTgzQGwgNQDgDhEAABpHawAY8TgfQDAgOgDADjEAABoAAAAAAAAAz3ASeQAAAwFkXvYCgP8TPwF/gB8AnwUuACAABwDCgQEA/xMXAS+AHwCfBVMAAgAJAG+7AAD/ExcBL4AfAJ8FKAACAAkAStUBAP8OFwEvgB8ANwSGAAIACQCvlAEA/wk/AX+AHwCfBToAAgAEAAAAAAAAAAAAAAAAAAAAAAAAACqQ
                EOF
              '')
            ];
          })
        ];
      };
    };
  };
}
```
And my original configuration:
```nix
{
  inputs = { 
    nixpkgs.url = "github:nazarewk/nixpkgs/hardware-firmware-edid-fix";
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations = {
      samara = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({ pkgs, ... }: {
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
          })
        ];
      };
    };
  };
}
```
Both of these used to work. I used the top one before you turned the PR into a hardware module, and the bottom one after.

I've reverted to my original solution before this PR which still does work, it is just not as nice:
```nix
{
  systemd.services.edid = let
    edid =
      "AP///////wBB0P8JAAAAAAAAAQMIAAB46u6Vo1RMmSYPUFQhCACBwIEAgYCVAKnAswABAQEB79wAGPE4QEAwIDoAwA4xAAAaAAAAEAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAkUCAzBARJA/BAMjCQcHgwEAAOMFwwFtGgAAAgcw8AAEYAJLAuYGBQFgSgDlAYuEkAFWXgCgoKApUDAgNQCAaCEAABpvwgCgoKBVUDAgNQCAaCEAABo06YAYcTgzQGwgNQDgDhEAABpHawAY8TgfQDAgOgDADjEAABoAAAAAAAAAz3ASeQAAAwFkXvYCgP8TPwF/gB8AnwUuACAABwDCgQEA/xMXAS+AHwCfBVMAAgAJAG+7AAD/ExcBL4AfAJ8FKAACAAkAStUBAP8OFwEvgB8ANwSGAAIACQCvlAEA/wk/AX+AHwCfBToAAgAEAAAAAAAAAAAAAAAAAAAAAAAAACqQ";
  in {
    enable = true;   
    script = ''    
      sleep 3
      echo ${edid} | base64 -d > /sys/kernel/debug/dri/1/DP-1/edid_override
      echo 1 >/sys/kernel/debug/dri/1/DP-1/trigger_hotplug
    '';
    wantedBy = [ "graphical.target" ];
  };   
}
```

From: "meutraa" <meutraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 03 Apr 2024 10:33:59 +0000
Message-ID: <279789.rc1549443566@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1549443566
X-GitHub-Login: meutraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -167,13 +189,60 @@ in
> [...]
> +          before = [ "graphical.target" "multi-user.target" ];
> +          wantedBy = [ "graphical.target" "multi-user.target" ];
> +          enable = true;
> +          script = ''
> +            export PATH="${lib.makeBinPath (with pkgs; [ findutils coreutils ])}:$PATH"
> +
> +            edid_paths=(
> +              /run/current-system/firmware/edid

```
$ find /run/current-system/firmware/edid/ -maxdepth 1 -name edid.bin
/run/current-system/firmware/edid/edid.bin

$ find /run/current-system/firmware/edid -maxdepth 1 -name edid.bin

$ ls /run/current-system/firmware/edid
edid.bin
```

The paths in edid_paths have to end with a / for maxdepth 1 to work. I tested this with normal files and it is not true, but for some reason it is true with /run/current-system/firmware/edid. Some weirdness because of it being a symlink maybe.

As a result: 

Applying '' to '/sys/kernel/debug/dri/0000:03:00.0/DP-1' output
cat: '': No such file or directory

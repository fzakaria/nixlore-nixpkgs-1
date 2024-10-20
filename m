From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sun, 20 Oct 2024 04:54:12 +0000
Message-ID: <348588.rc1807640848@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800377347@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800377347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807640848
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,103 @@
> [...]
> +        "swap.target"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +      documentation = [ "man:swapspace(8)" ];
> +      description = "Swapspace, a dynamic swap space manager";
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
> +        StateDirectory = lib.mkIf (cfg.settings.swappath == "/var/lib/swapspace") "swapspace";

It does work outside `/var/lib` I've tried `/shed/swamp` as the `settings.swappath` and it works as expected with correct permissions.

```shell
$ swapon --show
NAME           TYPE       SIZE  USED PRIO
/dev/nvme0n1p4 partition 16.2G 14.4G   -2
/dev/zram0     partition 13.8G 13.8G    5
/shed/swamp/1  file       6.7G    0B   -3
/shed/swamp/2  file       7.7G    0B   -4
```

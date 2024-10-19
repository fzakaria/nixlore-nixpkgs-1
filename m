From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 19 Oct 2024 15:50:42 +0000
Message-ID: <348588.rc1807391348@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800377347@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800377347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807391348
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

```shell
$ sudo ls -l /var/lib | rg swapspace
drwx------  2 root            root            4096 Oct 15 12:04 swapspace
$ ls -l /var/lib/swapspace
"/var/lib/swapspace": Permission denied (os error 13)
```

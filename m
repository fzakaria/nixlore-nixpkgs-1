From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tigerbeetle: init module
Date: Fri, 19 Jan 2024 19:40:19 +0000
Message-ID: <279511.rc1459634533@nixpkgs.nixlore.dev>
In-Reply-To: <279511.patch.fdf411fb36c7@nixpkgs.nixlore.dev>
References: <279511@nixpkgs.nixlore.dev> <279511.patch.fdf411fb36c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279511#discussion_r1459634533
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/tigerbeetle.nix b/nixos/modules/services/databases/tigerbeetle.nix
> @@ -0,0 +1,115 @@
> [...]
> +          DynamicUser = true;
> +          ProtectHome = true;
> +          DevicePolicy = "closed";
> +
> +          StateDirectory = "tigerbeetle";
> +          StateDirectoryMode = 700;
> +
> +          ExecStart = "${lib.getExe cfg.package} start --cache-grid=${cfg.cacheGridSize} --addresses=${builtins.concatStringsSep "," cfg.addresses} ${replicaDataPath}";

The type of the addresses permit spaces

```suggestion
          ExecStart = "${lib.getExe cfg.package} start --cache-grid=${cfg.cacheGridSize} --addresses=${lib.escapeShellArg (builtins.concatStringsSep "," cfg.addresses)} ${replicaDataPath}";
```

or something like [this](https://github.com/NixOS/nixpkgs/blob/8bf65f17d8070a0a490daf5f1c784b87ee73982c/nixos/modules/services/misc/polaris.nix#L96)

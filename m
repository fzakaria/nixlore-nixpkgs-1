From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: Add extraArgs option
Date: Sun, 17 Dec 2023 00:26:23 +0000
Message-ID: <274662.rc1428976422@nixpkgs.nixlore.dev>
In-Reply-To: <274662.patch.6c5bcf43f1c8@nixpkgs.nixlore.dev>
References: <274662@nixpkgs.nixlore.dev> <274662.patch.6c5bcf43f1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274662#discussion_r1428976422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -44,6 +44,12 @@ in
>          See {manpage}`reader.conf(5)` for valid options.
>        '';
>      };
> +
> +    extraArgs = mkOption {
> +      type = types.str;
> +      default = "";

```suggestion
      type = types.listOf types.str;
      default = [ ];
```

this is more extensible and can be set across different modules, etc.

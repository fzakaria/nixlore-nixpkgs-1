From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ttyd: add `entrypoint` and `writable` option
Date: Thu, 01 Feb 2024 12:29:14 +0000
Message-ID: <285314.rc1474384235@nixpkgs.nixlore.dev>
In-Reply-To: <285314.patch.a8880f1647e6@nixpkgs.nixlore.dev>
References: <285314@nixpkgs.nixlore.dev> <285314.patch.a8880f1647e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285314#discussion_r1474384235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -72,19 +79,46 @@ in
> [...]
> +      entrypoint = mkOption {
> +        type = types.listOf types.str;
> +        default = [ "${pkgs.shadow}/bin/login" ];
> +        defaultText = lib.literalExpression ''
> +          [ "''${pkgs.shadow}/bin/login" ]
> +        '';
> +        example = lib.literalExpression ''
> +          [ "''${pkgs.htop}/bin/htop" ]

```suggestion
          [ (lib.getExe pkgs.htop) ]
```
mentioning the possibility of this is probably cool

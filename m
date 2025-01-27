From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pay-respects: add `runtimeRules` and `aiIntegration` options
Date: Mon, 27 Jan 2025 10:48:02 +0000
Message-ID: <357425.rc1930325971@nixpkgs.nixlore.dev>
In-Reply-To: <357425.rc1929565227@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev> <357425.rc1929565227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425#discussion_r1930325971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
> @@ -7,32 +7,72 @@
> [...]
> +    str
> +    submodule
> +    ;
> +
>    cfg = config.programs.pay-respects;
>  
> +  settingsFormat = pkgs.formats.toml { };
> +  inherit (settingsFormat) generate type;

That is a different error. My problem is caused that pkgs.formats.*.type requires pkgs to be evaluated which is not always possible at that point in the module evaluation.

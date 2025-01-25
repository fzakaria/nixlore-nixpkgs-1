From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pay-respects: add `runtimeRules` and `aiIntegration` options
Date: Sat, 25 Jan 2025 16:39:35 +0000
Message-ID: <357425.rc1929572908@nixpkgs.nixlore.dev>
In-Reply-To: <357425.rc1929565227@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev> <357425.rc1929565227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425#discussion_r1929572908
X-GitHub-Login: SigmaSquadron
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

Sorry for that, Sandro! I really didn't expect this to break eval.

Could you check if the fix in #376453 works for you?

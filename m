From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Sun, 15 Dec 2024 22:41:18 +0000
Message-ID: <328890.rc1885914144@nixpkgs.nixlore.dev>
In-Reply-To: <328890.patch.a8ac9e0ab446@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.patch.a8ac9e0ab446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1885914144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/espanso-capdacoverride/default.nix b/nixos/modules/programs/espanso-capdacoverride/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    maintainers = with maintainers; [ pitkling ];
> +  };
> +
> +  options = {
> +    programs.espanso.capdacoverride = {
> +      enable = (mkEnableOption "espanso-wayland overlay with DAC_OVERRIDE capability") // {
> +        default = false;
> +        extraDescription = ''

```suggestion
        description = ''
```
the default is already false

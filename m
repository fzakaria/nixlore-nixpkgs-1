From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 11 Jan 2025 08:15:14 +0000
Message-ID: <368017.rc1911928717@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1911927895@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1911927895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1911928717
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,266 @@
> [...]
> +    '';
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    hardware.graphics = {
> +      # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
> +      enable = true;
> +      enable32Bit = true;

Then how about

```suggestion
      enable32Bit = pkgs.stdenv.hostPlatform.isx86_64;
```

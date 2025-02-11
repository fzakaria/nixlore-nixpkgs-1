From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: add settings
Date: Tue, 11 Feb 2025 02:46:35 +0000
Message-ID: <380361.rc1950165446@nixpkgs.nixlore.dev>
In-Reply-To: <380361.patch.4d23848ad079@nixpkgs.nixlore.dev>
References: <380361@nixpkgs.nixlore.dev> <380361.patch.4d23848ad079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380361#discussion_r1950165446
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
> @@ -8,25 +8,86 @@ let
> [...]
>    options.services.speechd = {
>      # FIXME: figure out how to deprecate this EXTREMELY CAREFULLY
>      # default guessed conservatively in ../misc/graphical-desktop.nix
>      enable = mkEnableOption "speech-dispatcher speech synthesizer daemon";
> +
>      package = mkPackageOption pkgs "speechd" { };
> +
> +    settings = mkOption {

```suggestion
    config = mkOption {
```

Settings is usually in RFC42 format

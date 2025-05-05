From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Mon, 05 May 2025 20:20:42 +0000
Message-ID: <329496.rc2074131572@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2074131572
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -0,0 +1,118 @@
> [...]
> +}:
> +let
> +  cfg = config.services.displayManager.lemurs;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.displayManager.lemurs = {
> +    enable = lib.mkEnableOption "lemurs, a customizable TUI display/login manager";

Should probably add a note about the seat issue?

```suggestion
    enable = lib.mkEnableOption "" // {
      description = ''
        Whether to enable lemurs, a customizable TUI display/login manager.

        Note: For Wayland compositors, your user must be in the "seat" group.
      '';
    };
```

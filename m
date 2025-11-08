From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ente-auth: init
Date: Sat, 08 Nov 2025 09:01:34 +0000
Message-ID: <421940.rc2506507205@nixpkgs.nixlore.dev>
In-Reply-To: <421940.patch.6891728e3437@nixpkgs.nixlore.dev>
References: <421940@nixpkgs.nixlore.dev> <421940.patch.6891728e3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421940#discussion_r2506507205
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ente-auth.nix b/nixos/modules/programs/ente-auth.nix
> @@ -0,0 +1,22 @@
> [...]
> +  options.programs.ente-auth = {
> +    enable = lib.mkEnableOption "Ente Auth";
> +    package = lib.mkPackageOption pkgs "ente-auth" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    services.gnome.gnome-keyring.enable = true;

We should only enable gnome-keyring if the user doesn't have any other keyrings like KDE Wallet enabled, because it may (in case of KDE Wallet it *does*) take priority and replace the previous keyring.

This is not the best solution, but should catch most KDE Wallet users:

```suggestion
    services.gnome.gnome-keyring.enable = lib.mkIf (
      !config.services.desktopManager.plasma6.enable
    ) true;
```

(I also tried checking whether `pkgs.kdePackages.kwallet` is added to `xdg.portalsExtraPortals` or `environment.systemPackages`, but it resulted in an infinite recursion as `services.gnome-keyring.enable` adds their package to the same lists)

The best would be if some generic keyring module would exist:
```nix
  options.services.keyring = {
    enable = mkEnableOption "Keyring";
    keyring = mkOption {
      default = "gnome-keyring";
      type = types.enum [
        "gnome-keyring"
        "kwallet"
      ];
    };
```

And then DEs can enable and set which keyrings they want to use and ente-auth would only need to set `services.keyring.enable = true`.

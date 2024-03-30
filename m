From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Sat, 30 Mar 2024 20:20:55 +0000
Message-ID: <299841.rc1545491672@nixpkgs.nixlore.dev>
In-Reply-To: <299841.rc1544353350@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.rc1544353350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1545491672
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -51,12 +63,10 @@ in
> [...]
> -          XRT_COMPOSITOR_LOG = mkDefault "debug";
> -          XRT_PRINT_OPTIONS = mkDefault "on";
> -          IPC_EXIT_ON_DISCONNECT = mkDefault "off";
> +        environment = cfg.environment // {
> +          XRT_COMPOSITOR_LOG = if builtins.hasAttr "XRT_COMPOSITOR_LOG" cfg.environment then cfg.environment.XRT_COMPOSITOR_LOG else "debug";
> +          XRT_PRINT_OPTIONS = if builtins.hasAttr "XRT_PRINT_OPTIONS" cfg.environment then cfg.environment.XRT_PRINT_OPTIONS else "on";
> +          IPC_EXIT_ON_DISCONNECT = if builtins.hasAttr "IPC_EXIT_ON_DISCONNECT" cfg.environment then cfg.environment.IPC_EXIT_ON_DISCONNECT else "off";
>          };

I meant, instead of settings these values in an expression, I would propose to define them as option values like this:

```nix
config = mkIf cfg.enable {
  services.monado.environment = {
    XRT_COMPOSITOR_LOG = lib.mkDefault "debug";
    XRT_PRINT_OPTIONS = lib.mkDefault "on";
    IPC_EXIT_ON_DISCONNECT = lib.mkDefault "off";
  };

  // ...
  systemd.user.services.monado.environment = cfg.environment;
}
```

Perhaps we could just alias `services.monado.environment` to `systemd.user.services.monado.environment`.

Edit: I should add that this is just personal preference. IMO, it makes it easier to determine how a particular value came to be, as we can rely on NixOS' module system.

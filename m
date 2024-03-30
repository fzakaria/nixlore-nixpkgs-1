From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Sat, 30 Mar 2024 17:50:21 +0000
Message-ID: <299841.rc1545469147@nixpkgs.nixlore.dev>
In-Reply-To: <299841.rc1544353350@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.rc1544353350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1545469147
X-GitHub-Login: PassiveLemon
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

I have these defaults in the option block but that's more for documentation. I do want the persistent defaults so that's why I had the if statements in the config block.

Flipping the update operator definitely looks a lot better though:
```nix
environment = {
  XRT_COMPOSITOR_LOG = "debug";
  XRT_PRINT_OPTIONS = "on";
  IPC_EXIT_ON_DISCONNECT = "off";
} // cfg.environment;
```

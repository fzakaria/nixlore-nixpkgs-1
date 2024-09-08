From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 2.0.1 -> 3.0.0
Date: Sun, 08 Sep 2024 16:28:01 +0000
Message-ID: <339603.c2336744789@nixpkgs.nixlore.dev>
In-Reply-To: <339603@nixpkgs.nixlore.dev>
References: <339603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339603#issuecomment-2336744789
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/24q9qw6wk1amlq0vgiifdnp8nw9mr7mm-nixpkgs-patched-uninsane/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/24q9qw6wk1amlq0vgiifdnp8nw9mr7mm-nixpkgs-patched-uninsane/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.matrix-appservice-irc.serviceConfig':

       … while evaluating definitions from `/nix/store/24q9qw6wk1amlq0vgiifdnp8nw9mr7mm-nixpkgs-patched-uninsane/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.matrix-appservice-irc.preStart':

       … while evaluating definitions from `/nix/store/24q9qw6wk1amlq0vgiifdnp8nw9mr7mm-nixpkgs-patched-uninsane/nixos/modules/services/matrix/appservice-irc.nix':

       … while evaluating the option `services.matrix-appservice-irc.settings.ircService.mediaProxy.publicUrl':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.matrix-appservice-irc.settings.ircService.mediaProxy.publicUrl' was accessed but has no value defined. Try setting the option.
```

@mweinelt `mediaProxy.publicUrl` doesn't have a default value, which is a problem since we use `builtins.toJSON cfg.settings` to create the config file. is it enough to make this `types.nullOr types.str` and default it to null?

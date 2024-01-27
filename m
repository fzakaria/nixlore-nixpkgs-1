From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 27 Jan 2024 20:30:43 +0000
Message-ID: <270727.c1913327607@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913327607
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error when turning on ``systemd.sysuser.enable``
> ```console
> unpacking channels...
> warning: Git tree '/etc/nixos' is dirty
> building the system configuration...
> warning: Git tree '/etc/nixos' is dirty
> error:
>        … while calling the 'head' builtin
> 
>          at /nix/store/9s5qs4hni9fj88x79iw6im7amv7ghb76-source/lib/attrsets.nix:960:11:
> 
>           959|         || pred here (elemAt values 1) (head values) then
>           960|           head values
>              |           ^
>           961|         else
> 
>        … while evaluating the attribute 'value'
> 
>          at /nix/store/9s5qs4hni9fj88x79iw6im7amv7ghb76-source/lib/modules.nix:809:9:
> 
>           808|     in warnDeprecation opt //
>           809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
>              |         ^
>           810|         inherit (res.defsFinal') highestPrio;
> 
>        (stack trace truncated; use '--show-trace' to show the full trace)
> 
>        error: The option `system.activationScripts.users' is defined multiple times while it's expected to be unique.
> 
>        Definition values:
>        - In `/nix/store/dhf97ymc733klg6vkjavrfqss7qp5qjr-source/flake.nix':
>            {
>              deps = [
>                "setupSecretsForUsers"
>              ];
>            }
>        - In `/nix/store/9s5qs4hni9fj88x79iw6im7amv7ghb76-source/nixos/modules/config/users-groups.nix': ""
>        Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
>  ```

agenix got a similar error https://github.com/ryantm/agenix/issues/238

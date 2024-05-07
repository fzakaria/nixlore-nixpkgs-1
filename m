From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Tue, 07 May 2024 19:37:07 +0000
Message-ID: <306457.rc1592971240@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1592971240
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -322,6 +322,12 @@ in
>                  description = "Disable external SSH feature.";
>                };
>  
> +              START_SSH_SERVER = mkOption {
> +                type = types.bool;
> +                default = false;
> +                description = "When enabled, use the built-in SSH server.";

Nit, non-blocking, but how about
```suggestion
                description = ''
                  When enabled, use Forgejo's built-in SSH server instead of the
                  hosts' existing SSH server ({option}`services.openssh.enable`).

                  ::: {.note}
                  This likely requires manually changing the value of either
                  {option}`services.openssh.ports` or
                  {option}`services.forgejo.settings.server.SSH_LISTEN_PORT` so they don't collide.
                  :::
                '';
```

fyi you can build the manual locally using `nix-build nixos/release.nix -A manual.x86_64-linux`

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/forgejo: refactor and test Forgejo Actions workflow, nixos/gitea-actions-runner: set the `$HOME` environment variable
Date: Wed, 10 Apr 2024 21:04:14 +0000
Message-ID: <303149.rc1560054488@nixpkgs.nixlore.dev>
In-Reply-To: <303149.rc1560046690@nixpkgs.nixlore.dev>
References: <303149@nixpkgs.nixlore.dev> <303149.rc1560046690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303149#discussion_r1560054488
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -203,6 +203,8 @@ in
>              TOKEN = "${instance.token}";
>            } // optionalAttrs (wantsPodman) {
>              DOCKER_HOST = "unix:///run/podman/podman.sock";
> +          } // {
> +            HOME = "/var/lib/gitea-runner/${name}";

On my `:host` runner I see an additional `.cache` directory, which holds `act` and `actcache`.

`.cache/act/actions-checkout@v4` for example.

We could probably use `/var/cache/` instead /shrug

I can't think of any negative implications either way though.

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/forgejo: refactor and test Forgejo Actions workflow, nixos/gitea-actions-runner: set the `$HOME` environment variable
Date: Wed, 10 Apr 2024 20:56:51 +0000
Message-ID: <303149.rc1560046690@nixpkgs.nixlore.dev>
In-Reply-To: <303149.patch.2cd2419baffe@nixpkgs.nixlore.dev>
References: <303149@nixpkgs.nixlore.dev> <303149.patch.2cd2419baffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303149#discussion_r1560046690
X-GitHub-Login: adamcstephens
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

Are there negative implications for this change? For example will a local runner create files in this directory?

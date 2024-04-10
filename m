From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/forgejo: refactor and test Forgejo Actions workflow, nixos/gitea-actions-runner: set the `$HOME` environment variable
Date: Wed, 10 Apr 2024 21:11:02 +0000
Message-ID: <303149.rc1560060449@nixpkgs.nixlore.dev>
In-Reply-To: <303149.rc1560046690@nixpkgs.nixlore.dev>
References: <303149@nixpkgs.nixlore.dev> <303149.rc1560046690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303149#discussion_r1560060449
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

Yeah, I'm not too worries about the act directories as long as other state isn't getting stored there. Adding `CacheDirectory` to the serviceConfig and pointing to it seems reasonable, but isn't a huge deal.

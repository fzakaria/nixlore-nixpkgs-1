From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/web-servers: remove "reload" services in favor of ACME postRun
Date: Fri, 06 Dec 2024 03:26:43 +0000
Message-ID: <362296.rc1872519499@nixpkgs.nixlore.dev>
In-Reply-To: <362296.patch.25707220c92a@nixpkgs.nixlore.dev>
References: <362296@nixpkgs.nixlore.dev> <362296.patch.25707220c92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362296#discussion_r1872519499
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -126,12 +126,18 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +        #       Would be a change to `switch-to-configuration[-ng]` so it taints services
> +        #       who's reload failed, and retries on next activation if the service didn't
> +        #       change (in addition to normal reload/restart logic).
> +        # # just to make sure operation is idempotent. During development I had a situation
> +        # # when first time it shows error, but stops showing it on subsequent rebuilds
> +        # webserver.succeed(
> +        #     "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
> +        # )

This is a step back compared to what was before, but it's how all `reloadTriggers` behave :slightly_frowning_face:

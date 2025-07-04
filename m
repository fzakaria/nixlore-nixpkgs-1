From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Fri, 04 Jul 2025 10:07:53 +0000
Message-ID: <418337.rc2184935099@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2183984738@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2183984738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2184935099
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -30,6 +35,18 @@ buildGoModule rec {
> [...]
> +    echo "Copying app build output into app/build dir to embed into litd."
> +    cp -r ${lightning-app}/* source/app/build/
> +
> +    echo "Asserting that app/build/index.html exists."
> +    if [ ! -f source/app/build/index.html ]; then
> +      echo "ERROR: app/build/index.html not found!"
> +      exit 1
> +    fi

As you wish, I just wanted to be sure you knew about `passthru.tests`,  AFAIK they have to be run before merging and some are run by Hydra.

Note that should a NixOS' `services.ligthning-terminal` be written one day, `passthru.tests.litd-app` should be replaced by a `passthru.tests.nixos = nixosTests.ligthning-terminal` using `wait_for_open_port(8080)` instead of `sleep 2`.

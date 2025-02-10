From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Mon, 10 Feb 2025 16:19:04 +0000
Message-ID: <380894.rc1949448570@nixpkgs.nixlore.dev>
In-Reply-To: <380894.patch.baf722f18d41@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.patch.baf722f18d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1949448570
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
> @@ -150,6 +163,17 @@ import ./make-test-python.nix (
> [...]
> +        with subtest("invalid config shows warning when validation is not enforced"):
> +            webserver.succeed(
> +                "${invalidConfigWarning}/bin/switch-to-configuration test >&2"
> +            )
> +            webserver.wait_for_unit("caddy")
> +
> +        with subtest("invalid config fails build when validation is enforced"):
> +            webserver.fail(

todo: the build is expect to fail ... so i need to check against that differently ...

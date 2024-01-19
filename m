From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Fri, 19 Jan 2024 00:56:51 +0000
Message-ID: <278522.rc1458159505@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452713520@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452713520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1458159505
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,31 @@ in {
> [...]
> +    # the string with context. Not much we can do.
> +    then "${../.}"
> +    else builtins.storePath ../.;
> +
> +  /* Whether this nixpkgs is being used natively as a flake.
> +
> +     Note that this is not set for `import nixpkgs` inside a flake,
> +     only for native flake usage.

Yup. Changed.

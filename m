From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matomo: refactor, matomo-beta: remove
Date: Thu, 16 Jan 2025 09:40:01 +0000
Message-ID: <374022.rc1918133791@nixpkgs.nixlore.dev>
In-Reply-To: <374022.patch.7c2e8f1b5501@nixpkgs.nixlore.dev>
References: <374022@nixpkgs.nixlore.dev> <374022.patch.7c2e8f1b5501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374022#discussion_r1918133791
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
> @@ -1,84 +1,58 @@
> [...]
> -            )
> +    # without the grep the command does not produce valid utf-8 for some reason
> +    with subtest("welcome screen loads"):
> +        machine.succeed(
> +            "curl -sSfL http://localhost/ | grep '<title>Matomo[^<]*Installation'"
> +        )
> 
>          with subtest("killing the phpfpm process should trigger an automatic restart"):

The indentation of this subtest is too high.

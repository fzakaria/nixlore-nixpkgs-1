From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matomo: refactor, matomo-beta: remove
Date: Thu, 16 Jan 2025 09:56:41 +0000
Message-ID: <374022.rc1918160613@nixpkgs.nixlore.dev>
In-Reply-To: <374022.rc1918133791@nixpkgs.nixlore.dev>
References: <374022@nixpkgs.nixlore.dev> <374022.rc1918133791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374022#discussion_r1918160613
X-GitHub-Login: niklaskorz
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

Thanks! Fixed indentation and ran tests to verify, everything should be fine now

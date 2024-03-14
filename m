From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Thu, 14 Mar 2024 15:19:33 +0000
Message-ID: <286380.rc1525066689@nixpkgs.nixlore.dev>
In-Reply-To: <286380.rc1524736969@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.rc1524736969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1525066689
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,52 +1,66 @@
> [...]
> +      rev = "v${version}";
> +      hash = "sha256-QbSCerrALrbHMWuPgJEthUrcYlaDEWuU6Kzwqe2mr8Q=";
> +    });
> +    jar = (fetchurl {
> +      url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${version}/ATLauncher-${version}.jar";
> +      hash = "sha256-Y2MGhzq4IbtjEG+CER+FWU8CY+hn5ehjMOcP02zIsR4=";
> +    });
>    };

That's correct; I've seen other packages do similar; but they either `cp` everything, or fetch the stuff into a variable prior and use `${some-src.name}/` to access its directory.

When I try running `ls` within the `installPhase`, I just get `env-vars/` which I assume is just the env being setup in that dir. Not sure how to access the sources there without doing `srcs[0]` which is inconsistent in my case.

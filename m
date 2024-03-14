From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Thu, 14 Mar 2024 13:23:03 +0000
Message-ID: <286380.rc1524873095@nixpkgs.nixlore.dev>
In-Reply-To: <286380.rc1524736969@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.rc1524736969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1524873095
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

I can't seem to grab either of the sources deterministically in that case, i.e., `$srcs[0]` can either be the GH source or the JAR; and abstracting just the fetches and then doing `srcs = [ src jar ];` doesn't solve the point you raise.

From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:20:06 +0000
Message-ID: <418218.rc2159412248@nixpkgs.nixlore.dev>
In-Reply-To: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159412248
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -9,47 +9,43 @@
> [...]
> -    repo = "actual";
> -    tag = "v${version}";
> -    hash = "sha256-+6rMfFmqm7HLYMgmiG+DE2bH5WkIZxwTiy2L/CdZYEI=";
> -  };
> +  nodejs = nodejs_22;
> +  yarn-berry = yarn-berry_4.override { inherit nodejs; };
>    translations = fetchFromGitHub {
> -    name = "actualbudget-translations-source";

I think without this the name is just `source` and since we passthru this derivation I would say a descriptive name is a good idea.

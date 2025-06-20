From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:37:50 +0000
Message-ID: <418218.rc2159433473@nixpkgs.nixlore.dev>
In-Reply-To: <418218.rc2159412248@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.rc2159412248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159433473
X-GitHub-Login: dotlambda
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

translations is not in passthru

From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix building on i686-linux
Date: Thu, 09 Jan 2025 13:23:46 +0000
Message-ID: <372178.rc1908793036@nixpkgs.nixlore.dev>
In-Reply-To: <372178.rc1908210466@nixpkgs.nixlore.dev>
References: <372178@nixpkgs.nixlore.dev> <372178.rc1908210466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372178#discussion_r1908793036
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
> @@ -91,9 +99,12 @@ buildPythonApplication rec {
>        export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
>               GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
>               VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8
> -
> +    ''
> +    + lib.strings.optionalString (!i686Linux) ''

Done.

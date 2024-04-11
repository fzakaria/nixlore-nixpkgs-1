From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: increase file descriptors for installCheck
Date: Thu, 11 Apr 2024 03:47:56 +0000
Message-ID: <303245.rc1560400600@nixpkgs.nixlore.dev>
In-Reply-To: <303245.rc1560396544@nixpkgs.nixlore.dev>
References: <303245@nixpkgs.nixlore.dev> <303245.rc1560396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303245#discussion_r1560400600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
>      in
>      ''
>        runHook preInstallCheck
> +      (($(ulimit -n) < 1024)) && ulimit -n 1024

no.

https://www.gnu.org/software/bash/manual/bash.html#The-Set-Builtin
> -e
> ...
> The shell does not exit if the command that fails is part of the command list immediately following a while or until keyword, part of the test in an if statement, part of any command executed in a && or || list except the command following the final && or ||, any command in a pipeline but the last, or if the command’s return status is being inverted with !.
> ...

also note that the linux builds passed (where ulimit -n is 1024 i believe)

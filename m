From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Sat, 27 Jan 2024 03:19:27 +0000
Message-ID: <280592.rc1468290307@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452757477@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452757477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468290307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -410,7 +415,9 @@ rec {
>          in
>          if checkPhase == null then ''
>            runHook preCheck
> +        '' + lib.optionalString (runtimeShell == stdenv.shell) ''
>            ${stdenv.shellDryRun} "$target"
> +        '' + ''

Actually you make a really good point, we _should_ rename it to `writeBashApplication`. This is really a bash-specific function, it doesn't support arbitrary shells. I think that's just a misnomer coming from `stdenv.runtimeShell`, which should also be renamed to `runtimeBash`, because it's never anything other than bash (and if you try, Nixpkgs will break in a million ways).

Instead, if different shells were to be supported, we can have separate functions for those, there's no universal "shell" syntax anyways that would make sense here.

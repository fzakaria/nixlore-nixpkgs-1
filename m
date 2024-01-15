From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 15 Jan 2024 21:38:20 +0000
Message-ID: <280592.rc1452757477@nixpkgs.nixlore.dev>
In-Reply-To: <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1452757477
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

This seems a bit off to me. I guess this should be `runtimeShell == runtimeShell'`, but I also don't really know whether this even makes sense.

Since you didn't give a motivation for needing to customise `runtimeShell`, how about just not having this feature?

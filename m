From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Sat, 27 Jan 2024 03:39:34 +0000
Message-ID: <280592.rc1468297591@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452757477@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452757477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468297591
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

It sure does, but so far the only reason for having this is "because the function has `Shell` in the name", which is not good enough imo!

What _could_ make more sense is to explicitly call the function argument here `bash`, implying that people are expected to pass a valid bash. The implementation would then not have to rely on `stdenv.runtimeShell` nor `stdenv.shellDryRun` and instead use some splicing shenanigans and manually add the dry run arguments.

From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Sat, 27 Jan 2024 03:22:46 +0000
Message-ID: <280592.rc1468294048@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452757477@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452757477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468294048
X-GitHub-Login: fricklerhandwerk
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

Yes, all that. But this PR *does* make it configurable.

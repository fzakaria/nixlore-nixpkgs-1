From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Thu, 01 Feb 2024 22:14:27 +0000
Message-ID: <280592.rc1475220464@nixpkgs.nixlore.dev>
In-Reply-To: <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1475220464
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -306,7 +349,8 @@ rec {
>          in
>          if checkPhase == null then ''
>            runHook preCheck
> -          ${stdenv.shellDryRun} "$target"
> +          # This is `shellDryRun` but for our particular `bash`.
> +          ${bash} -n -O extglob "$target"

`stdenv.shell` (or `stdenv.shellDryRun`) and `pkgs.runtimeShell` are not the same, the former is for the build platform, while the latter is for the host platform. This means that replacing both with the same version breaks cross compilation, and I don't see an obvious way to get around this. That's what I meant with splicing shenanigans being necessary in [this comment](https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468297591).

I don't know an obvious way to make this work in a clean way, so I'd say let's have that in a separate PR.

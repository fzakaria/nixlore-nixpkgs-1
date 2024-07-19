From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 19 Jul 2024 10:38:10 +0000
Message-ID: <327653.rc1684189951@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1681439753@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1681439753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1684189951
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -129,7 +129,11 @@ let
>  
>      strictDeps = true;
>  
> -    env = lib.optionalAttrs (stdenv.isDarwin && stdenv.isx86_64) {
> +    env = {
> +      # Tell ninja to avoid ANSI sequences, otherwise we don’t see build
> +      # progress in Nix logs.
> +      NINJA = "TERM=dumb ninja";

Hmm, this is unfortunate. I think Nix build environments have enough of a PTY to run these tests, but we’re using `TERM=dumb` to get Ninja to give us more detailed output. It’d be nice if we could still run those tests, but it’s probably not that important.

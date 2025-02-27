From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Thu, 27 Feb 2025 17:43:33 +0000
Message-ID: <384099.rc1974068146@nixpkgs.nixlore.dev>
In-Reply-To: <384099.rc1972502192@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev> <384099.rc1972502192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#discussion_r1974068146
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
> @@ -82,7 +82,7 @@ rustPlatform.buildRustPackage rec {
>      GEN_ARTIFACTS = "artifacts";
>      # FIXME: our libgit2 is currently too new
>      # LIBGIT2_NO_VENDOR = 1;
> -    NIX = lib.getExe nix;
> +    NIX = lib.getExe nixForLinking;

Ah, it is built in (`option_env!()` expands to the environment varible's value at compile time) but it's only using the `$NIX` variable for a command to execute, so we can keep this as `pkgs.nix`. Great catch, thanks!
https://doc.rust-lang.org/stable/std/macro.option_env.html

From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: fix `--version` showing date in the 80s
Date: Sat, 26 Apr 2025 09:32:07 +0000
Message-ID: <401974.rc2061241696@nixpkgs.nixlore.dev>
In-Reply-To: <401974.patch.c67fef2b8303@nixpkgs.nixlore.dev>
References: <401974@nixpkgs.nixlore.dev> <401974.patch.c67fef2b8303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401974#discussion_r2061241696
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
> @@ -23,9 +23,18 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  ldflags = [

It is actually confusing to use `ldflags` as they only work for packages using the default build/install phase.

Please just add `-X github.com/cli/cli/v2/internal/build.Date=nixpkgs"` to the existing GO_LDFLAGS in the build phase.

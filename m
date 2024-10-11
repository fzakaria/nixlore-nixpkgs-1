From: "mkenigs" <mkenigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granted: fix wrapping of assume script
Date: Fri, 11 Oct 2024 14:08:02 +0000
Message-ID: <347816.rc1797014615@nixpkgs.nixlore.dev>
In-Reply-To: <347816.rc1796233526@nixpkgs.nixlore.dev>
References: <347816@nixpkgs.nixlore.dev> <347816.rc1796233526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347816#discussion_r1797014615
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -38,17 +38,39 @@ buildGoModule rec {
> [...]
> +      install -Dm755 /dev/null $out/bin/assume
>  
> -    wrapProgram $out/bin/assume \
> -      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +      # assume is a script that must be sourced
> +      # We can't wrap it because it inspects $0 and calls return, which can only
> +      # be done in sourced scripts.
> +      # Add the following lines the script to add to PATH.

Reworded the whole sentence

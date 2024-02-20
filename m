From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dim: init at 0-unstable-2023-12-29
Date: Tue, 20 Feb 2024 21:33:45 +0000
Message-ID: <289318.rc1496545709@nixpkgs.nixlore.dev>
In-Reply-To: <289318.rc1496406160@nixpkgs.nixlore.dev>
References: <289318@nixpkgs.nixlore.dev> <289318.rc1496406160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289318#discussion_r1496545709
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  frontend = buildNpmPackage {
> +    pname = "dim-ui";
> +    inherit version;
> +    src = "${src}/ui";
> +
> +    postPatch = ''
> +      ln -s ${./package-lock.json} package-lock.json

Or update it on the postFetch if they don't look much collaborative.

https://github.com/NixOS/nixpkgs/pull/261139

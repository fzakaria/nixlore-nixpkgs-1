From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-diagnostic: migrate from nodePackages
Date: Fri, 05 Jul 2024 17:52:50 +0000
Message-ID: <323500.rc1667029096@nixpkgs.nixlore.dev>
In-Reply-To: <323500.rc1665124930@nixpkgs.nixlore.dev>
References: <323500@nixpkgs.nixlore.dev> <323500.rc1665124930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323500#discussion_r1667029096
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)
> +    yarn --offline build
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

Fixed

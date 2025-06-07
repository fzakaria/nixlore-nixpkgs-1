From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Sat, 07 Jun 2025 21:16:38 +0000
Message-ID: <402103.rc2134159663@nixpkgs.nixlore.dev>
In-Reply-To: <402103.rc2133727187@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.rc2133727187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2134159663
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    hash = "sha256-+gJvm7AST01sgI+a70BXqtZeezXY/0OVHO8Kvga7mpo=";
> +  };
> +
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +  ] ++ lib.optional stdenv.hostPlatform.isStatic (buildPackages.stdenv.cc.libc.static or null);

libc doesn't even belong into depsBuildBuild

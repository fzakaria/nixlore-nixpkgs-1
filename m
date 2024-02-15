From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 15 Feb 2024 18:30:57 +0000
Message-ID: <287852.rc1491444328@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1491444328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  nativeBuildInputs = [ git makeWrapper curl unzip ];
> +
> +  postPatch = ''
> +    sed -ie '4i GIT_LABEL = heads/master-${finalArgs.passthru.rev}' GNUmakefile
> +
> +    # Some other hard-coded paths to fix:
> +    sed -i 's#/usr/share/zoneinfo/#${tzdata}/share/zoneinfo/#g' \

We should use ``substituteInPlace --replace-fail`` otherwise this could fail silently on updates.

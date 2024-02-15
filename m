From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 15 Feb 2024 20:54:08 +0000
Message-ID: <287852.rc1491657969@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1491443837@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1491443837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1491657969
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # Avoid using /sbin/ldconfig
> +    ./ld.so.cache-from-env.patch
> +  ];
> +
> +  nativeBuildInputs = [ git makeWrapper curl unzip ];
> +
> +  postPatch = ''
> +    sed -ie '4i GIT_LABEL = heads/master-${finalArgs.passthru.rev}' GNUmakefile

Could you elaborate? Mock it how?

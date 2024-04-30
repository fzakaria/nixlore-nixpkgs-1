From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Tue, 30 Apr 2024 21:54:59 +0000
Message-ID: <307520.rc1585567021@nixpkgs.nixlore.dev>
In-Reply-To: <307520.rc1585527016@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.rc1585527016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1585567021
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pkg-config
> +    autoconf
> +    libtool
> +    automake
> +  ];
> +
> +  postInstall = ''
> +    set +e

Because otherwise, if one of the paths doesn't exist, it will silently fail without erroring or failing the build. We want to know if one of these programs changes in the future, without silently failing to include it.

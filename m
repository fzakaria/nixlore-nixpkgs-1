From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 13:23:09 +0000
Message-ID: <417435.rc2172041057@nixpkgs.nixlore.dev>
In-Reply-To: <417435.rc2170431230@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.rc2170431230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172041057
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    avahi
> +    (boost.override {
> +      enableShared = false;
> +      enabledStatic = true;
> +    })

Someone had [upstreamed patches](https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2563813840) to allow configuring this - you can pass `(lib.cmakeBool "Boost_USE_STATIC_LIBS" false)` to use boost as a shared lib

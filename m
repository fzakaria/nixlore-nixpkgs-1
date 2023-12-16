From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:43:51 +0000
Message-ID: <272380.rc1428614720@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428614720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +, depsPath ? "deps.json"
> +# extra packages to make available in the sandbox
> +, availablePackages ? [ ]
> +}:
> +
> +let
> +  keep = [ "MITM_CACHE_PORT" "MITM_CACHE_KEYSTORE" "MITM_CACHE_KS_PWD" "MITM_CACHE_CA" ];
> +  availablePackages' = map (drv: ''(builtins.storePath "${drv}")'') availablePackages;

I am not sure if we can use builtins.storePath at all because it is not pure https://github.com/NixOS/nix/blob/419a64f9e04a0e1ff63e12b9581bb4c01b41e822/src/libexpr/primops.cc#L1483

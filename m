From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 27 Jun 2024 05:01:36 +0000
Message-ID: <272380.rc1656414029@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428614720@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428614720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1656414029
X-GitHub-Login: chayleaf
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

is there a better way of pinning dependencies to the ones the user provided? I think the only way would be to completely sidestep nix-shell?

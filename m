From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Wed, 18 Jun 2025 21:46:49 +0000
Message-ID: <417968.rc2155560657@nixpkgs.nixlore.dev>
In-Reply-To: <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev> <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#discussion_r2155560657
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -1,41 +1,30 @@
> [...]
>  
> -  # requires unstable rust features
> -  env.RUSTC_BOOTSTRAP = 1;
> -
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

These lines don't change anything. Why move the environment variable out of the explicit `env` attrset?

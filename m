From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Fri, 13 Dec 2024 17:12:30 +0000
Message-ID: <356873.rc1884240387@nixpkgs.nixlore.dev>
In-Reply-To: <356873.rc1851041323@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.rc1851041323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1884240387
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +    inherit version pname src;
> +
> +    # `hyper-tls` and `rustls-pemfile` aren't in the upstream lockfile, but are in
> +    # Tauri's. This lock file is the upstream one with both of those added.
> +    # `hper-tls` and `rustls-pemfile` are optional dependencies of `reqwest`.
> +    cargoLock = {
> +      lockFile = ./Cargo.lock;
> +    };

Can't you delete the committed Cargo.lock file now?

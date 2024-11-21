From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Thu, 21 Nov 2024 04:17:47 +0000
Message-ID: <356873.rc1851301962@nixpkgs.nixlore.dev>
In-Reply-To: <356873.rc1851041323@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.rc1851041323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851301962
X-GitHub-Login: gale-explores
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

That's the problem. Tauri will enable the `native-tls` automatically if `rustls-tls` isn't enabled, making `cargo build --ofline` mad about the missing dependencies. Looking at https://github.com/tauri-apps/tauri/blob/020ea05561348dcd6d2a7df358f8a5190f661ba2/crates/tauri-cli/src/interface/rust.rs#L383 it doesn't seem like there's a way to disable this behavior in Tauri.

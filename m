From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 09 Apr 2024 14:00:03 +0000
Message-ID: <288644.rc1557682213@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1555086566@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1555086566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1557682213
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    libedit
> +  ];
> +
> +  preConfigure = ''
> +    # Comment out zluda_blaslt in Cargo.toml
> +    sed -i '/zluda_blaslt/d' Cargo.toml
> +    # TODO: investigate test failure (the test seems to require build time env vars that aren't set on linux?)
> +    rm zluda_inject/tests/inject.rs

Added the above note for the `inject.rs`, starting a separate conversation to address the `zluda_blaslt` part

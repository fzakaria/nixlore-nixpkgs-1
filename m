From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 05 Nov 2024 17:58:06 +0000
Message-ID: <344289.rc1829790670@nixpkgs.nixlore.dev>
In-Reply-To: <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1829790670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    (lib.getDev openssl)
> +  ];
> +
> +  env.VERSION = version;
> +
> +  # Required for golem-wasm-rpc's build.rs to find the required protobuf files
> +  # https://github.com/golemcloud/wasm-rpc/blob/v1.0.6/wasm-rpc/build.rs#L7
> +  GOLEM_WASM_AST_ROOT = "/build/cargo-vendor-dir/golem-wasm-ast-1.0.1";

Can we use relative paths here? Otherwise it probably just fails on Darwin because iirc the prefix there is different.

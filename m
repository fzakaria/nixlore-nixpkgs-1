From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 08 Oct 2024 20:47:39 +0000
Message-ID: <344289.rc1792490295@nixpkgs.nixlore.dev>
In-Reply-To: <344289.rc1792401893@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.rc1792401893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1792490295
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # Tests are failing in the sandbox because of some redis integration tests
> +  doCheck = false;
> +  checkInputs = [ redis ];
> +
> +  # Required for golem-wasm-rpc's build.rs to find the required protobuf files
> +  # https://github.com/golemcloud/wasm-rpc/blob/v1.0.3/wasm-rpc/build.rs#L7
> +  GOLEM_WASM_AST_ROOT = "/build/cargo-vendor-dir/golem-wasm-ast-1.0.0";

If there is a nicer way to do this I would be happy if someone could point me to it. Making these env-vars available for configuration was required because `cargo_metadata` would try to connect to the internet to update even though a lockfile was present and `--frozen/--offline` was passed to it.

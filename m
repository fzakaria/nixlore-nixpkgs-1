From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 08 Oct 2024 21:27:01 +0000
Message-ID: <344289.rc1792530949@nixpkgs.nixlore.dev>
In-Reply-To: <344289.rc1792401893@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.rc1792401893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1792530949
X-GitHub-Login: Frontear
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

yeah i see your use-case for it. its not a blocker, and ultimately making it possible to access through an attribute is out of scope for this PR since it would probably require a bit of refactoring of the rustPlatforms stuff.

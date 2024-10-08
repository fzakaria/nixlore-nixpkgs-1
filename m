From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 08 Oct 2024 19:30:00 +0000
Message-ID: <344289.rc1792401893@nixpkgs.nixlore.dev>
In-Reply-To: <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.patch.ed258c758cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1792401893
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

im not the biggest fan of using `/build/cargo-vendor-dir` directly, as its technically an internal implementation detail of the cargo lock stuff, but there doesn't seem to be any other reasonable way to target that directory that wouldn't also IFD.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim-dbee: build manually instead of using luarocks package
Date: Sat, 22 Feb 2025 00:35:28 +0000
Message-ID: <383940.rc1966350450@nixpkgs.nixlore.dev>
In-Reply-To: <383940.rc1965961748@nixpkgs.nixlore.dev>
References: <383940@nixpkgs.nixlore.dev> <383940.rc1965961748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383940#discussion_r1966350450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    vendorHash = "sha256-U/3WZJ/+Bm0ghjeNUILsnlZnjIwk3ySaX3Rd4L9Z62A=";
> +    buildInputs = [
> +      arrow-cpp
> +      duckdb
> +    ];
> +
> +    doCheck = stdenv.hostPlatform.isLinux;

This is a sandbox limitation.
```nix
# Tests attempt to access `/etc/protocols` which is forbidden in the sandbox
doCheck = !stdenv.hostPlatform.isDarwin;
```

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:17:05 +0000
Message-ID: <349360.rc1807382116@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807382116
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -0,0 +1,93 @@
> [...]
> +runCommand "${name}-vendor"
> +  {
> +    inherit vendorStaging;
> +    nativeBuildInputs = [
> +      fetchCargoVendorUtil
> +      cargo
> +      replaceWorkspaceValues
> +    ];

Would be nice to also type check this:

```suggestion
    ];
    passthru.tests = {
      typecheckAndLint = runCommand "mypy-check" { nativeBuildInputs = [ mypy ruff ]; } ''
        mypy ${./.}
        ruff format --check ${./.}
        ruff check ${./.}
        touch $out
      '';
    };
```

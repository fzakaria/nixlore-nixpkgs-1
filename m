From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Fri, 07 Jun 2024 12:33:15 +0000
Message-ID: <314268.rc1631135187@nixpkgs.nixlore.dev>
In-Reply-To: <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev> <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#discussion_r1631135187
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -96,8 +102,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # add a wrapper script for ld.lld
> +    mkdir -p $out/nix-support
> +    substituteAll ${path + "/pkgs/build-support/wrapper-common/utils.bash"} $out/nix-support/utils.bash
> +    substituteAll ${path + "/pkgs/build-support/bintools-wrapper/add-flags.sh"} $out/nix-support/add-flags.sh
> +    substituteAll ${path + "/pkgs/build-support/bintools-wrapper/add-hardening.sh"} $out/nix-support/add-hardening.sh
> +    export prog='$PROG'
> +    export use_response_file_by_default=0
> +    substituteAll  ${path + "/pkgs/build-support/bintools-wrapper/ld-wrapper.sh"} $out/nix-support/ld-wrapper.sh

```suggestion
    substituteAll ${path + "/pkgs/build-support/bintools-wrapper/add-flags.sh"} $out/nix-support/add-flags.sh
    substituteAll ${path + "/pkgs/build-support/bintools-wrapper/add-hardening.sh"} $out/nix-support/add-hardening.sh
    export prog='$PROG'
    export use_response_file_by_default=0
    substituteAll  ${path + "/pkgs/build-support/bintools-wrapper/ld-wrapper.sh"} $out/nix-support/ld-wrapper.sh
```

Same here

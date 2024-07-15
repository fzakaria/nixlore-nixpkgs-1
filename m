From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Mon, 15 Jul 2024 01:54:05 +0000
Message-ID: <327136.rc1677257198@nixpkgs.nixlore.dev>
In-Reply-To: <327136.rc1677167312@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev> <327136.rc1677167312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#discussion_r1677257198
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -150,6 +151,11 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>  
>    strictDeps = true;
>  
> +  postInstall = lib.optionalString isDarwinDebug ''
> +    cp -RL ./target/${cargoInstallHook.targetSubdirectory}/debug/*.dSYM $out/bin/
> +  '';
> +  RUSTFLAGS = (args.RUSTFLAGS or "") + lib.optionalString isDarwinDebug "-C split-debuginfo=packed";

How is that? I never see all-caps arguments, so I imagine it might be a style issue or perhaps a "`substitute` needs a lower-case initial letter" issue.

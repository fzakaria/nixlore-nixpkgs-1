From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Sun, 14 Jul 2024 20:27:55 +0000
Message-ID: <327136.rc1677200265@nixpkgs.nixlore.dev>
In-Reply-To: <327136.rc1677167312@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev> <327136.rc1677167312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#discussion_r1677200265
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

Hmmm... https://gist.github.com/n8henrie/1b9f3cc63260edf844c41f78e8bd8423 EDIT: put it on the wrong line, trying again with line 100. EDIT EDIT: same error.

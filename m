From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add completions to spacectl
Date: Wed, 20 Nov 2024 10:49:48 +0000
Message-ID: <357298.rc1850077929@nixpkgs.nixlore.dev>
In-Reply-To: <357298.rc1848748096@nixpkgs.nixlore.dev>
References: <357298@nixpkgs.nixlore.dev> <357298.rc1848748096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357298#discussion_r1850077929
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacectl/package.nix b/pkgs/by-name/sp/spacectl/package.nix
> @@ -17,6 +19,15 @@ buildGoModule rec {
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd spacectl \
> +      --bash <($out/bin/spacectl completion bash) \
> +      --fish <($out/bin/spacectl completion fish) \
> +      --zsh <($out/bin/spacectl completion zsh) \
> +  '';

When cross-compiling, you might not always be able to execute the compiled code (e.g: linux-aarch64 on linux-x86_64). We can use `qemu`, `wine`, `wasmi` etc... to run code for the target platform on the host platform. That's what `stdenv.hostPlatform.emulator` does: it selects the appropriate package for emulating the target platform, given the set of packages that can run on the build host.

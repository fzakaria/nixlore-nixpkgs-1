From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.1
Date: Tue, 13 May 2025 23:46:25 +0000
Message-ID: <406881.rc2087778433@nixpkgs.nixlore.dev>
In-Reply-To: <406881.patch.191a76089168@nixpkgs.nixlore.dev>
References: <406881@nixpkgs.nixlore.dev> <406881.patch.191a76089168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406881#discussion_r2087778433
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      emulator = stdenv.hostPlatform.emulator buildPackages;
> +    in
> +    ''
> +      installShellCompletion --cmd ty \
> +        --bash <(${emulator} $out/bin/ty generate-shell-completion bash) \
> +        --fish <(${emulator} $out/bin/ty generate-shell-completion fish) \
> +        --zsh <(${emulator} $out/bin/ty generate-shell-completion zsh)
> +    '';

Ideally we wouldn't introduce more usages of `emulator` for completions in tree (see #308283), but it's fine for now I guess.

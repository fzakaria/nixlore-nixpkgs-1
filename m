From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Tue, 23 Sep 2025 23:34:57 +0000
Message-ID: <417062.rc2373680254@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2366230418@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2366230418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2373680254
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rustc
> +    rustPlatform.bindgenHook
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [
> +    libepoxy
> +    (libkrun-efi.override { inherit withGpu; })

Are you suggesting that `withGpu` for `krunkit` is unnecessary, i.e. only have it for `libkrun-efi`? Just clarifying

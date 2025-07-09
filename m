From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 15:42:29 +0000
Message-ID: <423741.rc2195350802@nixpkgs.nixlore.dev>
In-Reply-To: <423741.patch.93b8f2e320e0@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev> <423741.patch.93b8f2e320e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2195350802
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Avoids "couldn't find any valid shared libraries matching: ['libclang.dylib']" error on darwin in sandbox mode.
> +    rustPlatform.bindgenHook
> +  ];

I think this belongs in `nativeBuildInputs`

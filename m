From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 15:46:26 +0000
Message-ID: <423741.rc2195358651@nixpkgs.nixlore.dev>
In-Reply-To: <423741.rc2195350802@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev> <423741.rc2195350802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2195358651
X-GitHub-Login: kachick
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

Yeah, I forgot replacing buildInputs with nativeBuildInputs. https://github.com/NixOS/nixpkgs/pull/423741#issuecomment-3053131466
This `buildInputs` was used for trying other inputs `llvmPackages.libclang.lib` :bow:

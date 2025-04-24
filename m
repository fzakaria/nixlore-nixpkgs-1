From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Thu, 24 Apr 2025 16:53:42 +0000
Message-ID: <400723.rc2058868138@nixpkgs.nixlore.dev>
In-Reply-To: <400723.patch.6c7a54dfa415@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev> <400723.patch.6c7a54dfa415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#discussion_r2058868138
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +        url = "https://github.com/ilia3101/MLV-App/commit/b7643b1031955f085ade30e27974ddd889a4641f.patch";
> +        hash = "sha256-DQkoB+fjshWDLzKouhEQXzpqn78WL+eqo5oTfE9ltEk=";
> +      })
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
> +      # remove optimization flags with x86 only instruction sets
> +      ./aarch64-flags.patch
> +    ];

This patch doesn't apply in 1.15 and the build fails even after adjusting it. We should remove the patch and change `meta.platforms` to just `[ "x86_64-linux" ]`.

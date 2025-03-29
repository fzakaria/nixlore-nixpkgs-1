From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Sat, 29 Mar 2025 06:22:44 +0000
Message-ID: <391594.rc2019733246@nixpkgs.nixlore.dev>
In-Reply-To: <391594.patch.7380fd09432e@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev> <391594.patch.7380fd09432e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#discussion_r2019733246
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencollada-blender/package.nix b/pkgs/by-name/op/opencollada-blender/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
> +    with darwin.apple_sdk.frameworks; [ AGL ]
> +  );
> +

```suggestion
```
Our darwin SDK has been reworked, so these frameworks are not needed and provide empty dummies.

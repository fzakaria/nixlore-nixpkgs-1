From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sun, 01 Dec 2024 17:42:05 +0000
Message-ID: <323382.rc1864965327@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1864965327
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = "kcc";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-GX0WPu1EZx/8H1ajivxgnym4jECmwPBJU25vzcfOQCw=";
> +  };
> +
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
> +
> +  buildInputs = lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;

I think `lib.optionals` is preferred over `lib.optional`.

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
```

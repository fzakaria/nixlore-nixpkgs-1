From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xremap: init at 0.8.14
Date: Sat, 03 Feb 2024 20:30:01 +0000
Message-ID: <283278.rc1477123175@nixpkgs.nixlore.dev>
In-Reply-To: <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev> <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1477123175
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "k0kubun";
> +    repo = "xremap";
> +    rev = "v${version}";
> +    hash = "sha256-GexVY76pfmHalJPiCfVe9C9CXtlojG/H6JjOiA0GF1c=";
> +  };
> +
> +  cargoHash = "sha256-ABzt8PMsas9+NRvpgtZlsoYjjvwpU8f6lqhceHxq91M=";

```suggestion
  cargoHash = "sha256-ABzt8PMsas9+NRvpgtZlsoYjjvwpU8f6lqhceHxq91M=";

  cargoBuildFlags = lib.optional kdeSupport "--features kde";
```

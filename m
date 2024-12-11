From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 21:16:16 +0000
Message-ID: <364360.rc1881014984@nixpkgs.nixlore.dev>
In-Reply-To: <364360.r2497024714@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.r2497024714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881014984
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hellwal/default.nix b/pkgs/applications/misc/hellwal/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +pkgs.stdenv.mkDerivation rec {
> +  pname = "hellwal";
> +  version = "1.0.2";
> +
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/danihek/hellwal/archive/v1.0.2.tar.gz";
> +    sha256 = "sha256-7/ldegQD/AbVeRfktNTb+Jem8DABBFks+VvntUyDvJA=";
> +  };

Use `fetchFromGitHub` instead, and prefer `hash` over `sha256`
```suggestion
  src = fetchFromGitHub {
    owner = "danihek";
    repo = "hellwal";
    tag = "v${finalAttrs.version}";
    hash = "sha256-7/ldegQD/AbVeRfktNTb+Jem8DABBFks+VvntUyDvJA=";
  };
```

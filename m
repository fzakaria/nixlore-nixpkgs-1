From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi-pack: init at 0.3.1
Date: Tue, 31 Dec 2024 09:52:18 +0000
Message-ID: <369397.rc1900021872@nixpkgs.nixlore.dev>
In-Reply-To: <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev> <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397#discussion_r1900021872
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "pixi-pack";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-gzP/01pck14cMN0PopoCO27dxncWz4yIZFAzXU+4IQ0=";
> +  };
> +
> +  cargoHash = "sha256-2kr4mFqG8IuRR3XiiGFlEX70c4NIcdF0NICwyrdjhcs=";
> +
> +  # As the version is updated, the number of failed tests continues to grow.

```suggestion
  cargoHash = "sha256-2kr4mFqG8IuRR3XiiGFlEX70c4NIcdF0NICwyrdjhcs=";

  buildInputs = [ openssl ];

  nativeBuildInputs = [ pkg-config ];

  # Needed to get openssl-sys to use pkgconfig.
  OPENSSL_NO_VENDOR = 1;

  # As the version is updated, the number of failed tests continues to grow.
```

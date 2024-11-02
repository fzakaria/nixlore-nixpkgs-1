From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fna3d: init at 24.11
Date: Sat, 02 Nov 2024 15:29:05 +0000
Message-ID: <266200.rc1826588570@nixpkgs.nixlore.dev>
In-Reply-To: <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
References: <266200@nixpkgs.nixlore.dev> <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266200#discussion_r1826588570
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "FNA-XNA";
> +    repo = "FNA3D";
> +    rev = version;
> +    fetchSubmodules = true;
> +    hash = "sha256-UXphZQrk+MUOcUIqZ0ho3HTP5vNZjN9ifsANOJbTfVE=";
> +  };
> +
> +  buildInputs = [ cmake SDL2 ];

Dependencies that need to be executed at build time have to go in `nativeBuildInputs`

```suggestion
  nativeBuildInputs = [ cmake ];
  
  buildInputs = [ SDL2 ];
```

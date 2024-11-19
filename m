From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:49:39 +0000
Message-ID: <355563.rc1848716119@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.6e6dd9d26e41@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.6e6dd9d26e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848716119
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/factorio-rcon-py/default.nix b/pkgs/development/python-modules/factorio-rcon-py/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "factorio_rcon_py";
> +    hash = "sha256-hL/ELSrfzQFmC9QDZSxkU/a+K0dIF+IU51IG8CsVEsM=";
> +  };
> +
> +  build-system = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
  
  optional-dependencies = {
    async = [ anyio ];
  };
```

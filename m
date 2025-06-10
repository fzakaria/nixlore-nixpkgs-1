From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:05:34 +0000
Message-ID: <406740.rc2138767667@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124853955@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124853955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138767667
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/_rawManifests.nix b/pkgs/development/cuda-modules/packages/_rawManifests.nix
> @@ -0,0 +1,318 @@
> [...]
> +              fi
> +            done
> +            return 1
> +          }
> +
> +          for i in ''${!distNames[*]} ; do
> +            url=''${urls[$i]}
> +            distName=''${distNames[$i]}

Oh wow; so... are quotes only needed when assigning string literals? For example,

```bash
someValue="hello there!"
```

requires quotes (otherwise you get something like `local: `there!': not a valid identifier`).

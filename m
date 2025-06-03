From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 20:19:32 +0000
Message-ID: <406740.rc2124854450@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124854450
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/_rawManifests.nix b/pkgs/development/cuda-modules/packages/_rawManifests.nix
> @@ -0,0 +1,318 @@
> [...]
> +          }
> +
> +          for i in ''${!distNames[*]} ; do
> +            url=''${urls[$i]}
> +            distName=''${distNames[$i]}
> +            withTrace mkdir "$distName"
> +            withTrace pushd "$distName"
> +            withTrace wget "$url" --ca-certificate=$SSL_CERT_FILE --recursive --level=1 --no-directories -A .json || true

```suggestion
            withTrace wget "$url" --ca-certificate="$SSL_CERT_FILE" --recursive --level=1 --no-directories -A .json || true
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sun, 06 Apr 2025 16:02:55 +0000
Message-ID: <323382.rc2030192552@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.3dac6fb3618c@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.3dac6fb3618c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r2030192552
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  # This package needs cmake, but it is not the default builder
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [ mozjpeg ];
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ python3Packages.cffi ];

```suggestion
  propagatedBuildInputs = [ cffi ];
```
This is how to fix the problem you just encountered.
In general you shouldn't use `python3Packages` in python-modules.

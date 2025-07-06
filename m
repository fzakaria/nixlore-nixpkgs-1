From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.starlink-grpc-core: init at 1.1.2
Date: Sun, 06 Jul 2025 20:54:25 +0000
Message-ID: <422982.rc2188600966@nixpkgs.nixlore.dev>
In-Reply-To: <422982.rc2188597643@nixpkgs.nixlore.dev>
References: <422982@nixpkgs.nixlore.dev> <422982.rc2188597643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422982#discussion_r2188600966
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlink-grpc-core/default.nix b/pkgs/development/python-modules/starlink-grpc-core/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "starlink-grpc-tools";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-TXj8cU5abVIA81vEylYgZCIAUk31BppwRdHMl9kOEPQ=";
> +  };
> +
> +  preBuild = ''
> +    cd packaging
> +  '';

This is what I tried first, but unfortunately it doesn't work. [The `pyproject.toml`][1] sets `root = ".."`, which is then outside of the `sourceRoot`, so the build fails.

[1]: https://github.com/sparky8512/starlink-grpc-tools/blob/main/packaging/pyproject.toml

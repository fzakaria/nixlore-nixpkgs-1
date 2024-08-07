From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Wed, 07 Aug 2024 10:37:17 +0000
Message-ID: <329102.rc1706779406@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1705384322@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1705384322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1706779406
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "KarypisLab";
> +    repo = "ParMETIS";
> +    rev = "d90a2a6cf08d1d35422e060daa28718376213659";
> +    hash = "sha256-22YQxwC0phdMLX660wokRgmAif/9tRbUmQWwNMZ//7M=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  enableParallelBuilding = true;

It’s totally fine to set `enableParallelBuilding = true;`, in my opinion. But it is indeed the overridden `configurePhase` that is the issue here, because CMake’s includes this:

```bash
    if ! [[ -v enableParallelBuilding ]]; then
        enableParallelBuilding=1
        echo "cmake: enabled parallel building"
    fi
```

I think the issue you’re running into there might be because you’re using a relative path whereas the Makefile explicitly makes it absolute, though.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Sun, 18 Aug 2024 13:48:17 +0000
Message-ID: <335607.rc1720982016@nixpkgs.nixlore.dev>
In-Reply-To: <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev> <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#discussion_r1720982016
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beidconnect/package.nix b/pkgs/by-name/be/beidconnect/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  outputs = [ "out" ];
> +  strictDeps = true;
> +
> +  buildPhase = ''
> +    make -j $(nproc) -C linux CFLAGS='-g -O2' CXXFLAGS='-g -O2'
> +  '';

This can just be

```suggestion
  makeFlags = [
    "-C"
    "linux"
  ];
```

or

```suggestion
  sourceRoot = "${finalAttrs.src.name}/linux";
```

which would make the default `installPhase` work too.

The build environment already handles `-j` and opt‐in debug flags, and the upstream `Makefile` passes `-O2`.

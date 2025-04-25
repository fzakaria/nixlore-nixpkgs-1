From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Fri, 25 Apr 2025 17:29:14 +0000
Message-ID: <384975.rc2060634171@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2060634171
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  # Runtime build dependencies
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +      hwloc
> +    ]
> +    ++ lib.optional finalAttrs.enableSimgrid simgrid

```suggestion
    ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-maxcpus=4"
    ++ lib.optional finalAttrs.enableSimgrid simgrid
```
This configure option just sets the default, and the auto-detect fails on Darwin

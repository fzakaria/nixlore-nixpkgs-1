From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Thu, 25 Sep 2025 13:24:38 +0000
Message-ID: <384975.rc2379081991@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2379081991
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    (lib.optional stdenv.hostPlatform.isDarwin (lib.enableFeature true "maxcpus=4"))
> +  ];
> +  # No need to add flags for CUDA, it should be detected by ./configure
> +
> +  postConfigure = ''
> +    # Patch shebangs recursively because a lot of scripts are used
> +    shopt -s globstar
> +    patchShebangs --build **/*.sh

```suggestion
    shopt -s globstar
    patchShebangs --build **/*.sh
    shopt -u globstar
```
To restore the previous shell state

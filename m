From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Wed, 06 Mar 2024 22:15:46 +0000
Message-ID: <293017.rc1515226046@nixpkgs.nixlore.dev>
In-Reply-To: <293017.patch.76427d3992c7@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev> <293017.patch.76427d3992c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#discussion_r1515226046
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-IZ1K7n4OrhI52u7EH0ljVkKwc/uf53sMd9qpTLjvzls=";
> +  };
> +
> +  buildInputs = [
> +    pahole
> +    linuxHeaders
> +  ];

The other kernel packages typically do:

```
nativeBuildInputs = kernel.moduleBuildDependencies;
```

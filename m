From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Sat, 15 Feb 2025 15:57:25 +0000
Message-ID: <381975.rc1957144156@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1957144156
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    # zstd from top-level scope, not python-modules scope
> +    pkgs.zstd
> +  ];
> +
> +  setupPyBuildFlags = [
> +    "--dynamic-link-zstd"
> +  ];

```suggestion
  pypaBuildFlags = [ "--config-setting=--global-option=--dynamic-link-zstd" ];
```
and then set `pypaBuildFlags` instead.

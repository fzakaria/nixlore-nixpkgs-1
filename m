From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cramjam: 2.8.3 -> 2.9.1-unstable-2025-01-04
Date: Wed, 12 Feb 2025 14:23:07 +0000
Message-ID: <381445.rc1952754141@nixpkgs.nixlore.dev>
In-Reply-To: <381445.patch.36acd90a17fd@nixpkgs.nixlore.dev>
References: <381445@nixpkgs.nixlore.dev> <381445.patch.36acd90a17fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381445#discussion_r1952754141
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -13,29 +16,52 @@
> [...]
> +    c-blosc2
> +    isa-l
> +  ];
> +
> +  # Do not build those libraries from source. Use the nixpkgs ones instead.
> +  maturinBuildFlags = [
> +    "--features=use-system-blosc2-shared"
> +    "--features=use-system-isal-shared"

```suggestion
  ] ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-darwin") [
    "--features=use-system-isal-shared"
```

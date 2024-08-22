From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aerosandbox: init at 4.2.5; python312Packages.neurafoil: init at 0.2.3
Date: Thu, 22 Aug 2024 14:20:56 +0000
Message-ID: <326696.rc1727156562@nixpkgs.nixlore.dev>
In-Reply-To: <326696.patch.9635ec4e5c03@nixpkgs.nixlore.dev>
References: <326696@nixpkgs.nixlore.dev> <326696.patch.9635ec4e5c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326696#discussion_r1727156562
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit version format;
> +
> +    python = "py3";
> +    dist = "py3";
> +    hash = "sha256-9WxeXmcOZpKpNn8r6REudQlDRXavym52tvKajYJIfXA=";
> +  };
> +
> +  build-system = [ setuptools ];

```suggestion
```
We don't need `build-system` when we use `format = "wheel"` (which means, `pyproject = false`).
This is because `pypaBuildHook` is not used in this case.
https://github.com/NixOS/nixpkgs/blob/cb8e0012488c0947bcfbcef402faf65259a53011/pkgs/development/interpreters/python/mk-python-derivation.nix#L263-L271

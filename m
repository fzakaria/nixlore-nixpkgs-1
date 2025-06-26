From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Thu, 26 Jun 2025 13:07:55 +0000
Message-ID: <388514.rc2169032608@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2169032608
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-TDVULNb/oH66/UX20mC89NSx8YPe8mPwNCB9+phavP4=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = [ python3Packages.jsonschema ];
> +
> +  buildInputs = [ fw-ectool ];

Since this package is not a library and contains only a single binary, I assume you want something like this instead:

```suggestion
  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ fw-ectool ]}}" ];
```

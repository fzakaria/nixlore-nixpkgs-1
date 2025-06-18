From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.7.2 -> 3.9.1
Date: Wed, 18 Jun 2025 21:48:39 +0000
Message-ID: <410305.rc2155562492@nixpkgs.nixlore.dev>
In-Reply-To: <410305.patch.9435c037d339@nixpkgs.nixlore.dev>
References: <410305@nixpkgs.nixlore.dev> <410305.patch.9435c037d339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410305#discussion_r2155562492
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  pythonRelaxDeps = [
> +    "pyopenssl"
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  ''; # TODO

```suggestion
  '';
```

Are any tests being run? If not please document this with `doCheck = false;` and a comment

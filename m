From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Thu, 16 Jul 2026 21:12:49 +0000
Message-ID: <378389.rc3598959001@nixpkgs.nixlore.dev>
In-Reply-To: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.patch.62e477981263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3598959001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    substituteInPlace logica/common/logica_test.py --replace-fail \
> +      '  """Run one test."""' \
> +      '  """Run one test."""
> +      if any(f"@Engine(\"{engine}\")" in open(src).read()
> +             for engine in ["bigquery", "psql"]):
> +        return'
> +
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
    ''
    + lib.optionalString stdenv.hostPlatform.isDarwin ''
```

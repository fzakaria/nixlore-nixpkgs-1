From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rexi: init at 1.2.0
Date: Thu, 17 Apr 2025 04:51:36 +0000
Message-ID: <398469.rc2048226886@nixpkgs.nixlore.dev>
In-Reply-To: <398469.patch.7c11907fdfdd@nixpkgs.nixlore.dev>
References: <398469@nixpkgs.nixlore.dev> <398469.patch.7c11907fdfdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398469#discussion_r2048226886
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rexi/package.nix b/pkgs/by-name/re/rexi/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Optional: Patch pyproject.toml to accept newer versions
> +  # This is an alternative to disabling checks
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'textual = "^0.52.1"' 'textual = ">=0.52.1"' \
> +      --replace-fail 'typer = "^0.9.0"' 'typer = ">=0.9.0"'
> +  '';

```suggestion
  pythonRelaxDeps = [
    "textual"
    "typer"
  ];
```

So we can enable check now?

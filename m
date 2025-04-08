From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 07:58:31 +0000
Message-ID: <396754.rc2032622983@nixpkgs.nixlore.dev>
In-Reply-To: <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.patch.a0ee269bc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032622983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    # Check the package version using Python import
> +    ${python.interpreter} -c "import colcon_core; assert colcon_core.__version__ == '${version}', f'Expected version ${version}, got {colcon_core.__version__}'"
> +
> +    # Print help for verification (but don't fail if this doesn't work)
> +    $out/bin/colcon --help || true
> +  '';
> +

```suggestion
```

I had a look and the issue is that the CLI cannot print its version.
It's not a big deal, just drop this then.

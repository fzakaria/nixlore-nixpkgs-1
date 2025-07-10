From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Thu, 10 Jul 2025 21:01:12 +0000
Message-ID: <420393.rc2198736215@nixpkgs.nixlore.dev>
In-Reply-To: <420393.patch.d29355f82e5f@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev> <420393.patch.d29355f82e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#discussion_r2198736215
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sqlite_vec" ];
> +
> +  meta = sqlite-vec-c.meta // {
> +    description = "Python bindings for sqlite-vec";
> +    maintainers = [ lib.maintainers.sarahec ];
> +    badPlatforms = [ "x86_64-darwin" ];

```suggestion
    badPlatforms = [
      # Segfaults during tests
      "x86_64-darwin"
    ];
```
Sorry to be picky there, but I think that it is quite important to state why the package is disabled on this given platform.

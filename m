From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-network: init at 0.33.0
Date: Wed, 21 Aug 2024 09:03:19 +0000
Message-ID: <336136.rc1724705205@nixpkgs.nixlore.dev>
In-Reply-To: <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev> <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136#discussion_r1724705205
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-network/default.nix b/pkgs/development/python-modules/scikit-network/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest
> +    nose
> +    pluggy
> +  ];
> +
> +  pythonImportscheck = [ "sknetwork" ];

```suggestion
  pythonImportsCheck = [ "sknetwork" ];
```

Also, looking at e.g. scikit-learn-extra, it seems to import-check all cythonized modules .. so maybe we should do that here? Or does `import sknetwork` load all of them anyway? Not sure tho

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discover-overlay: init at 0.7.0
Date: Thu, 11 Apr 2024 15:26:08 +0000
Message-ID: <295938.rc1561218814@nixpkgs.nixlore.dev>
In-Reply-To: <295938.patch.21c9e6650e60@nixpkgs.nixlore.dev>
References: <295938@nixpkgs.nixlore.dev> <295938.patch.21c9e6650e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295938#discussion_r1561218814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discover-overlay/package.nix b/pkgs/by-name/di/discover-overlay/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    wrapGAppsHook
> +  ];
> +
> +  makeWrapperArgs = [ "--set DISPLAY ':0.0'" ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pycairo
> +    setuptools

```suggestion
```

usually shouldn't be propagated. If needed it'd go in `buildInputs`, but iirc the `pyproject` bit should take care of that

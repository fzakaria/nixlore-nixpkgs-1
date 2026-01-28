From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camshark
Date: Wed, 28 Jan 2026 16:40:26 +0000
Message-ID: <408455.rc2737524479@nixpkgs.nixlore.dev>
In-Reply-To: <408455.patch.aab76733c28d@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev> <408455.patch.aab76733c28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455#discussion_r2737524479
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camshark/package.nix b/pkgs/by-name/ca/camshark/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools
> +    python3Packages.wheel
> +    wrapGAppsHook4
> +  ];

```suggestion
  nativeBuildInputs = [
    wrapGAppsHook4
    qt6.wrapQtAppsHook
  ];
  
  build-system = [
    python3Packages.setuptools
    python3Packages.wheel
  ];
```

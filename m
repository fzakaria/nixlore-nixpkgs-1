From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Thu, 03 Jul 2025 07:53:56 +0000
Message-ID: <421911.rc2182115218@nixpkgs.nixlore.dev>
In-Reply-To: <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev> <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911#discussion_r2182115218
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
> @@ -8,35 +8,40 @@
> [...]
>  
> -  nativeBuildInputs = [ python3Packages.pyqtwebengine.wrapQtAppsHook ];
> +  nativeBuildInputs = with python3Packages; [
> +    pyqtwebengine.wrapQtAppsHook
> +    tox
> +    hatchling
> +    pygame-ce
> +  ];

```suggestion
  build-system = [ hatchling ];

  nativeBuildInputs = with python3Packages; [
    pyqtwebengine.wrapQtAppsHook
    tox
    pygame-ce
  ];
```

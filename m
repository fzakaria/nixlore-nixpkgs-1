From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kinparse: unstable 2019-12-18 -> 1.2.3
Date: Sun, 25 May 2025 21:20:02 +0000
Message-ID: <410868.rc2106309889@nixpkgs.nixlore.dev>
In-Reply-To: <410868.patch.88a78211ca14@nixpkgs.nixlore.dev>
References: <410868@nixpkgs.nixlore.dev> <410868.patch.88a78211ca14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410868#discussion_r2106309889
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kinparse/default.nix b/pkgs/development/python-modules/kinparse/default.nix
> @@ -2,37 +2,46 @@
> [...]
>    };
>  
> -  pythonImportsCheck = [ "kinparse" ];
> +  # Remove python2 build support as it breaks python >= 3.13
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace-fail "universal = 1" "universal = 0"
> +'';

```suggestion
  '';
```
(nixfmt not happy about this)

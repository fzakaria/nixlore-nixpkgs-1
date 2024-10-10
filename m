From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Thu, 10 Oct 2024 00:51:51 +0000
Message-ID: <347567.rc1794430572@nixpkgs.nixlore.dev>
In-Reply-To: <347567.patch.31a40d3b346f@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev> <347567.patch.31a40d3b346f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#discussion_r1794430572
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -70,6 +71,9 @@ buildPythonPackage rec {
>      scikit-image
>    ];
>  
> +  # the check inputs are broken on darwin
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +

```suggestion
  optional-dependencies = {
    orca = [ orca ];
  };
```

and change `nativeCheckInputs` to `checkInputs`

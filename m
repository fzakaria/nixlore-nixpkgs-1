From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.readabilipy: fix Readability.js support
Date: Sun, 02 Mar 2025 16:30:06 +0000
Message-ID: <385146.rc1976666105@nixpkgs.nixlore.dev>
In-Reply-To: <385146.patch.6f134e29ca28@nixpkgs.nixlore.dev>
References: <385146@nixpkgs.nixlore.dev> <385146.patch.6f134e29ca28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385146#discussion_r1976666105
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readabilipy/default.nix b/pkgs/development/python-modules/readabilipy/default.nix
> @@ -34,23 +53,36 @@ buildPythonPackage rec {
>      regex
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  postPatch = ''
> +    ln -s ${javascript}/lib/node_modules/ReadabiliPy/node_modules readabilipy/javascript/node_modules

```suggestion
    ln -s $javascript/lib/node_modules/ReadabiliPy/node_modules readabilipy/javascript/node_modules
```

This makes `javascript` overrideable

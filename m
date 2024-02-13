From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: fix src, wheel version
Date: Tue, 13 Feb 2024 05:40:15 +0000
Message-ID: <288404.rc1487218360@nixpkgs.nixlore.dev>
In-Reply-To: <288404.patch.a54c8e2a04e9@nixpkgs.nixlore.dev>
References: <288404@nixpkgs.nixlore.dev> <288404.patch.a54c8e2a04e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288404#discussion_r1487218360
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
> @@ -147,6 +147,11 @@ buildPythonPackage rec {
>      "qcodes"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"0.0"' '"${version}"'

```suggestion
      --replace-fail 'default-version = "0.0"' 'default-version = "${version}"'
```

 be more specific in the replace

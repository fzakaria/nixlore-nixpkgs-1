From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wokkel: init at 18.0.0
Date: Sat, 31 May 2025 00:05:15 +0000
Message-ID: <412509.rc2116882723@nixpkgs.nixlore.dev>
In-Reply-To: <412509.patch.87649e7018e7@nixpkgs.nixlore.dev>
References: <412509@nixpkgs.nixlore.dev> <412509.patch.87649e7018e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412509#discussion_r2116882723
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wokkel/default.nix b/pkgs/development/python-modules/wokkel/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace wokkel/muc.py \
> +      --replace-fail "twisted.python.constants" "constantly"
> +  '';
> +
> +  nativeBuildInputs = [ setuptools ];

According to [the docs](https://github.com/NixOS/nixpkgs/blob/c936d57413b770679543a3aa85791f299b931a7b/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters), `nativeBuildInputs` is mainly used for executables.

```suggestion
  build-system = [ setuptools ];
```

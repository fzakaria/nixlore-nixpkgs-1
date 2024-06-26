From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.huepy: init at 1.2.1
Date: Wed, 26 Jun 2024 02:44:11 +0000
Message-ID: <322470.rc1653850241@nixpkgs.nixlore.dev>
In-Reply-To: <322470.patch.b3b3ed9a48b7@nixpkgs.nixlore.dev>
References: <322470@nixpkgs.nixlore.dev> <322470.patch.b3b3ed9a48b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322470#discussion_r1653850241
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huepy/default.nix b/pkgs/development/python-modules/huepy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "huepy";
> +    inherit version;
> +    hash = "sha256-Wym+73lzEvt2BhiLxc2Y94q49+AVdkJ6kxLxybILdZ0=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools];

I believe this is the recommended attribute for python build time dependencies.
See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

```suggestion
  build-system = [ setuptools ];
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunit: init at 4.7.0
Date: Wed, 04 Dec 2024 10:08:05 +0000
Message-ID: <336227.rc1869121986@nixpkgs.nixlore.dev>
In-Reply-To: <336227.patch.72a4e51b59e8@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev> <336227.patch.72a4e51b59e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227#discussion_r1869121986
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vunit-hdl/default.nix b/pkgs/development/python-modules/vunit-hdl/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "vunit_hdl";
> +    inherit version;
> +    hash = "sha256-ol+5kbq9LqhRlm4NvcX02PZJqz5lDjASmDsp/V0Y8i0=";
> +  };
> +
> +  patches = [ ./setuptools-relax-deps.patch ];

```suggestion
  pythonRelaxDeps = [
    "setuptools"
    "setuptools_scm"
  ];
```
Should also work

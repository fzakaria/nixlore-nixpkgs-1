From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sun, 23 Jun 2024 21:34:18 +0000
Message-ID: <321601.rc1650189903@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.711058531067@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.711058531067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1650189903
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +in with py.pkgs; buildPythonPackage rec {
> +  pname = "ludios_wpull";
> +  version = "5.0.3";
> +
> +  disabled = pythonOlder "3.12";
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```

this will use pypa to build package

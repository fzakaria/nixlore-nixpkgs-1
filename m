From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nameko: init at 2.4.1
Date: Mon, 22 Jan 2024 10:17:20 +0000
Message-ID: <282841.rc1461634805@nixpkgs.nixlore.dev>
In-Reply-To: <282841.patch.7c95720fd6c7@nixpkgs.nixlore.dev>
References: <282841@nixpkgs.nixlore.dev> <282841.patch.7c95720fd6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282841#discussion_r1461634805
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nameko/default.nix b/pkgs/development/python-modules/nameko/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, werkzeug
> +, wrapt
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nameko";
> +  version = "2.14.1";
> +  format = "setuptools";

Could you please check if PEP 518 is supported?

```suggestion
  pyproject = true;
```

and add `setuptools` as `nativeBuildInputs`.

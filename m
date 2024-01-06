From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytype: init at 2023.11.29;
Date: Sat, 06 Jan 2024 21:10:19 +0000
Message-ID: <272787.rc1443856460@nixpkgs.nixlore.dev>
In-Reply-To: <272787.patch.34b65ca17c0a@nixpkgs.nixlore.dev>
References: <272787@nixpkgs.nixlore.dev> <272787.patch.34b65ca17c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272787#discussion_r1443856460
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycnite/default.nix b/pkgs/development/python-modules/pycnite/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pycnite";
> +  version = "2023.10.11";
> +  pyproject = true;
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    inherit version;
    pname = "pycnite";
```

This allows to still download the source when users add something to `pname`.

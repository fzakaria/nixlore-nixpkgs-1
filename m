From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.array-record: 0.4.1 -> 0.5.0
Date: Tue, 31 Oct 2023 21:47:38 +0000
Message-ID: <264634.rc1378196108@nixpkgs.nixlore.dev>
In-Reply-To: <264634.patch.0ab756441cbb@nixpkgs.nixlore.dev>
References: <264634@nixpkgs.nixlore.dev> <264634.patch.0ab756441cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264634#discussion_r1378196108
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
> @@ -1,27 +1,36 @@
> [...]
>  buildPythonPackage rec {
>    pname = "array-record";
> -  version = "0.4.1";
> +  version = "0.5.0";
>    format = "wheel";
>  
> -  disabled = python.pythonVersion != "3.10";
> +  disabled = pythonOlder "3.9";

```suggestion
  # As of 2023-10-31, PyPI includes wheels for Python 3.9, 3.10, and 3.11.
  disabled = pythonOlder "3.9";
```
not sure what the best way to implement that version constraint is off the top of my head, but you get the idea

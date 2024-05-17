From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Fri, 17 May 2024 14:49:25 +0000
Message-ID: <310701.rc1605134489@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1605134489
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwinput/default.nix b/pkgs/development/python-modules/pwinput/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +}:
> +buildPythonPackage rec {
> +  pname = "pwinput";
> +  version = "1.0.3";
> +
> +  pyproject = true;
> +

The chance is pretty low that somebody will test the module on Python releases which are EOL.

```suggestion
  pyproject = true;

  disabled = pythonOlder "3.7";
```

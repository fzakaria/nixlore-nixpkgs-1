From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Sun, 21 Jan 2024 05:34:23 +0000
Message-ID: <279936.rc1460721614@nixpkgs.nixlore.dev>
In-Reply-To: <279936.patch.9062c56a9158@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.patch.9062c56a9158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1460721614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet-core/default.nix b/pkgs/development/python-modules/flet-core/default.nix
> @@ -12,14 +12,10 @@
>  
>  buildPythonPackage rec {
>    pname = "flet-core";
> -  version = "0.18.0";
> +  inherit (flet-client-flutter) version src;
>    format = "pyproject";

```suggestion
  pyproject = true;
```

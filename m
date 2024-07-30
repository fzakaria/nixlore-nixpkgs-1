From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.greatfet: add missing dependencies
Date: Tue, 30 Jul 2024 10:49:52 +0000
Message-ID: <331055.rc1696752920@nixpkgs.nixlore.dev>
In-Reply-To: <331055.rc1696752082@nixpkgs.nixlore.dev>
References: <331055@nixpkgs.nixlore.dev> <331055.rc1696752082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331055#discussion_r1696752920
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greatfet/default.nix b/pkgs/development/python-modules/greatfet/default.nix
> @@ -1,34 +1,54 @@
> [...]
>    };
>  
> -  disabled = !isPy3k;
> +  disabled = pythonOlder "3.8";
> +
> +  build-system = [
> +    setuptools
> +    setuptools-git-versioning

It doesn't complain if it's not there. So I guess we can just leave it as is

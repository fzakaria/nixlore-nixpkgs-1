From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.cron-descriptor: update, add pypaHooks, drop "setup.py test"
Date: Wed, 31 Jul 2024 10:52:20 +0000
Message-ID: <331241.rc1698309487@nixpkgs.nixlore.dev>
In-Reply-To: <331241.rc1698260891@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev> <331241.rc1698260891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241#discussion_r1698309487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -1,32 +1,34 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "cron_descriptor";
> -  version = "1.4";
> +  version = "1.4.3";
> +  pyproject = true;
> +  build-system = [ setuptools ];

Normally we would write build-system between postPatch and nativeCheckInputs

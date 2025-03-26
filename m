From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Wed, 26 Mar 2025 12:09:59 +0000
Message-ID: <388138.rc2014011020@nixpkgs.nixlore.dev>
In-Reply-To: <388138.rc2011028436@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev> <388138.rc2011028436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138#discussion_r2014011020
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beanhub-import/package.nix b/pkgs/by-name/be/beanhub-import/package.nix
> @@ -1,36 +1,28 @@
> [...]
> -  pydantic,
> -  pytz,
> -  pyyaml,
> +  python3,
>  }:
>  
> -buildPythonPackage rec {
> +python3.pkgs.buildPythonPackage rec {

When you move the package out of `pkgs/development/python-modules` into `pkgs/by-name`, you change the attribute name from from `python3Packages.beanhub-import` to `beanhub-import`, this means that if you want to use a non-standard python version (i.e. `python313` instead of just `python3`) you'll get conflicts. As such we don't put python libraries in `by-name`, only applications. I assumed this must be some application and not a library due to the move.

Since this is a library, please don't move it to `by-name`

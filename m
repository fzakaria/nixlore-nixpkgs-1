From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sun, 23 Jun 2024 21:33:46 +0000
Message-ID: <321601.rc1650189844@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.711058531067@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.711058531067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1650189844
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, packageOverrides ? self: super: {}
> +}:
> +
> +let
> +  defaultOverrides = [
> +    # override the version of packages pinned in pyproject.toml
> +    (self: super: {
> +      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

overrides can not be done for python modules, because it would introduce clashes with other dependencies

overrides can be done for applications. from my initial look wpull is intended to be used as an application and not python module ( eg import )

if that's the case then it needs to be moved to by-name https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

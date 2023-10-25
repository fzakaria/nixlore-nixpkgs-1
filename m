From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 21:52:43 +0000
Message-ID: <263242.rc1372361911@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1372337040@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1372337040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1372361911
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-p3nM80fOMtRmeKvOXuX40Fu9xH8gPgYyneXbUS678fE=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [
> +    emoji
> +    pydbus

something like this in `.../package.nix` works for me.
```nix
{
...
, python310Packages
}:
let
  # pydbus from mpris_server is constrained to python310
  python3Packages = python310Packages;
in
python3Packages.buildPythonApplication {
...
```

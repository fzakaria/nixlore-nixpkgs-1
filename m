From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 03 Apr 2026 08:04:02 +0000
Message-ID: <415886.rc3031911248@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r3031911248
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dependencies = [ pydantic ];
> +
> +  pythonImportsCheck = [ "geojson_pydantic" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    shapely

> Hmm, doesn't checkPhase always run on the build architecture as part of the usual build phases? 

I still have a preference to have it in `checkInputs` then, be it only for semantic purpose. The doc is pretty clear that `native*` is for $PATH and `checkInputs` for libs. I think it'll be more future proof as well.

> This is probably also why a majority of Python packages just puts every test dependency in nativeCheckInputs.

yes, but it bothers me to be honest. There might be a reason, but I havent't found it.

From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Sun, 18 Jan 2026 23:14:52 +0000
Message-ID: <415886.rc2702815729@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2702815729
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

Yes, but I think it should still be in `checkInputs`, because of that part of the doc:

> nativeCheckInputs for test tools needed on $PATH (such as ctest) and [setup hooks](https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks) (for example [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#python))
> checkInputs for libraries linked into test executables (for example the qcheck OCaml package)

but I can ask on discourse or matrix for confirmation if any doubt.

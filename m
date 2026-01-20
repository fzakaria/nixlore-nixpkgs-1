From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Tue, 20 Jan 2026 18:39:53 +0000
Message-ID: <415886.rc2709628263@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r2709628263
X-GitHub-Login: thunze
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

Don't worry about it. The history of `nativeCheckInputs` vs. `checkInputs` seems to be quite complex and tied to the existence of `strictDeps` from what I've read. While I understand the difference between the different `deps<host><target>` dependency types, I still can't quite wrap my head around the idea of `nativeCheckInputs` vs. `checkInputs` yet, to be honest (or rather, why we have both). I appreciate the effort though, thank you! :)

For Python packages it probably won't make much of a difference if dependencies are in `nativeCheckInputs` instead of `checkInputs` since `checkPhase` is run at build time (vice versa could lead to problems I think, but not in this case). This is probably also why a majority of Python packages just puts every test dependency in `nativeCheckInputs`.

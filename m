From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Thu, 16 Apr 2026 07:53:28 +0000
Message-ID: <415886.rc3091572376@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r3091572376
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

After taking a closer look, the [Python docs](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function) actually recommend using `nativeCheckInputs`:

> Test dependencies, like e.g. the test runner, should be added to `nativeCheckInputs`.

I asked on Matrix (Python room) about why we use `nativeCheckInputs` but unfortunately got no conclusive answer.

> and I think that people used to put test dependencies in `nativeCheckInputs` because there was a bug in checkInputs. This bug has since been fixed but inertia remains.

Are you referring to https://github.com/NixOS/nixpkgs/issues/161570? Because back when that issue was created, `nativeCheckInputs` wasn't a thing. In fact, https://github.com/NixOS/nixpkgs/pull/206742 (https://github.com/NixOS/nixpkgs/commit/33afbf39f6f2a6b37e99f070ba7d17a28c416d02) switched all usages of `checkInputs` to `nativeCheckInputs` because `checkInputs` used to behave like `nativeCheckInputs`.

In any case, I don't think this is worth blocking over in a review as it doesn't seem to provide any measurable benefit (I'm happy to be proven wrong on this!) and contradicts the Python docs.

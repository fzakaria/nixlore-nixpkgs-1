From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 03 Apr 2026 08:13:22 +0000
Message-ID: <415886.rc3031939104@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r3031939104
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

Ok, I was interested in digging this a bit more, and I think that people used to put test dependencies in `nativeCheckInputs` because there was a bug in checkInputs. This bug has since been fixed but inertia remains. Test dependencies should go in checkInputs now, see #161570 and [this comment](https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1086686837). The whole discussion is interesting. See also https://github.com/NixOS/nixpkgs/pull/206742

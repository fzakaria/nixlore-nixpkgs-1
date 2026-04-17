From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Fri, 17 Apr 2026 17:37:27 +0000
Message-ID: <415886.rc3102162742@nixpkgs.nixlore.dev>
In-Reply-To: <415886.rc2693925868@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev> <415886.rc2693925868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#discussion_r3102162742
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

I'm sorry but I still have a different interpretation. The sentence you quote says "like eg. the test runner" (like pytest, which is a cli tool and must be added to the PATH) and other part of the doc makes it clear that `native*` is for `PATH`, so executable, not dependencies. Ex for the stdenv doc

> nativeCheckInputs for test tools needed on $PATH (such as ctest) and [setup hooks](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks) (for example [pytestCheckHook](https://nixos.org/manual/nixpkgs/unstable/#python))
> 
> checkInputs for libraries linked into test executables (for example the qcheck OCaml package)

Imo, linkage is the equivalent of import for the python world.

I don't understand your point about #161570 and #206742 because the description of the latter seems to be consistent with my interpretation.

> 
> tl;dr: checkInputs used to be added to nativeBuildInputs, which means they are added to PATH but one cannot link to them when strictDeps is set. As linking to check-only libs is possible (quite common for ocaml for example) we need to distinguish
> 
>     checkInputs, added to buildInputs when doCheck is set. One can link against them.
>     nativeCheckInputs, added to nativeBuildInputs when doCheck is set. They are added to PATH.
>     (same for installCheck)



> In any case, I don't think this is worth blocking over in a review as it doesn't seem to provide any measurable benefit

Benefits: consistency, semantics and so less likely to become a problem later on. Both works today, but may not in the future.

I agree it's not worth to block on this, so if any other maintainer approves, it's fine by me :-)

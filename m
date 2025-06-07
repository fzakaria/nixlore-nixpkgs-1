From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at v1.4.0
Date: Sat, 07 Jun 2025 19:38:40 +0000
Message-ID: <414826.rc2134104408@nixpkgs.nixlore.dev>
In-Reply-To: <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
References: <414826@nixpkgs.nixlore.dev> <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414826#discussion_r2134104408
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  wrapGAppsHook4,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  blueprint-compiler,
> +  desktop-file-utils,
> +  gobject-introspection,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication {
  format = "other";
```
This almost certainly should be packaged as a python application!
If you set `"other"` format, `buildPythonApplication`can use meson too.
See e.g. the `refine` package for example: https://github.com/NixOS/nixpkgs/blob/0e9e520ad13e41b04e90db358f0bba0970c42180/pkgs/by-name/re/refine/package.nix#L1

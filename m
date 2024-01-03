From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Wed, 03 Jan 2024 01:32:00 +0000
Message-ID: <271597.rc1439997732@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1439997732
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -206,15 +206,15 @@ build inputs (see "Specifying dependencies"). The following are of special
> [...]
>  * `buildInputs ? []`: Build and/or run-time dependencies that need to be
>    compiled for the host machine. Typically non-Python libraries which are being
>    linked.
>  * `nativeCheckInputs ? []`: Dependencies needed for running the [`checkPhase`](#ssec-check-phase). These
>    are added to [`nativeBuildInputs`](#var-stdenv-nativeBuildInputs) when [`doCheck = true`](#var-stdenv-doCheck). Items listed in
>    `tests_require` go here.
> -* `propagatedBuildInputs ? []`: Aside from propagating dependencies,
> +* `dependencies ? []`: Aside from propagating dependencies,

```suggestion
* `propagatedBuildInputs ? []`: Aside from propagating dependencies,
* `dependencies ? []`: Run-time Python dependencies. Items listed in `project.requires`/`python_requires`.
```
`propagatedBuildInputs` will be much less frequent, but may be necessary in some cases.

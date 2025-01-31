From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mustache:_3.1.0_->_3.3.0,_ocamlPa?= =?utf-8?q?ckages.mustache-cli:_i=E2=80=A6?=
Date: Fri, 31 Jan 2025 06:13:47 +0000
Message-ID: <377574.rc1936730657@nixpkgs.nixlore.dev>
In-Reply-To: <377574.rc1932826633@nixpkgs.nixlore.dev>
References: <377574@nixpkgs.nixlore.dev> <377574.rc1932826633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377574#discussion_r1936730657
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
> @@ -2,34 +2,34 @@
> [...]
> -    sha256 = "19v8rk8d8lkfm2rmhdawfgadji6wa267ir5dprh4w9l1sfj8a1py";
> -  };
> -
> -  nativeBuildInputs = [ menhir ];
> -  buildInputs = [ ezjsonm ];
> -  propagatedBuildInputs = [ menhirLib ];
> -
> +import ./base.nix {

umm... The derivations using `mustache.override { doCheck = false; }` occur the following errors.

```
❯ nix-build -A ocamlPackages.mustache
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'ocaml5.2.1-mustache-3.3.0'
         whose name attribute is located at /Users/momeemt/develop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'ocaml5.2.1-mustache-3.3.0'

         at /Users/momeemt/develop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:419:7:

          418|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          419|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          420|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered

       at «none»:0: (source not available)
```

package.nix (mustache-ocaml)
```ocaml
{
  lib,
  ocamlPackages,
}:

let
  mustache = ocamlPackages.mustache.override {
    doCheck = false;
  };
in
ocamlPackages.buildDunePackage rec {
  pname = "mustache-cli";
  inherit (mustache) version src;

  propagatedBuildInputs = with ocamlPackages; [
    cmdliner
    jsonm
    mustache
  ];

  doCheck = true;
  checkInputs = with ocamlPackages; [
    ezjsonm
    ounit2
  ];

  meta = {
    description = "CLI for Mustache logic-less templates";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ momeemt ];
    inherit (src.meta) homepage;
    mainProgram = "mustache-ocaml";
  };
}
```

default.nix (mustache)
```ocaml
{
  lib,
  buildDunePackage,
  fetchFromGitHub,
  menhir,
  menhirLib,
  ounit,
  ezjsonm,
  mustache-ocaml,
  doCheck ? true,
}:
buildDunePackage rec {
  pname = "mustache";
  version = "3.3.0";
  src = fetchFromGitHub {
    owner = "rgrinberg";
    repo = "ocaml-mustache";
    tag = "v${version}";
    hash = "sha256-7rdp7nrjc25/Nuj/cf78qxS3Qy4ufaNcKjSnYh4Ri8U=";
  };

  nativeBuildInputs = [ menhir mustache-ocaml ];
  buildInputs = [ ezjsonm ];
  propagatedBuildInputs = [ menhirLib ];

  inherit doCheck;
  checkInputs = [ ounit ];

  meta = {
    description = "Mustache logic-less templates in OCaml";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      vbgl
      momeemt
    ];
    homepage = "https://github.com/rgrinberg/ocaml-mustache";
  };
}
```

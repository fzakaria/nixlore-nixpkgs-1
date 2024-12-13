From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: part-db
Date: Fri, 13 Dec 2024 12:42:59 +0000
Message-ID: <364907.c2541383200@nixpkgs.nixlore.dev>
In-Reply-To: <364907@nixpkgs.nixlore.dev>
References: <364907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364907#issuecomment-2541383200
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to package it myself, but I'm running into the following error:
```nix
{
  php,
  lib,
  fetchFromGitHub,
}:
php.buildComposerProject (finalAttrs: rec {
  pname = "part-db";
  version = "1.14.5";

  src = fetchFromGitHub {
    owner = "Part-DB";
    repo = "Part-DB-server";
    rev = "v${version}";
    hash = "sha256-KtNWog4aSnmgJsFckDuBrlnd9cj1f8kmSFi+nv2cZOg=";
  };

  vendorHash = "";

  meta = {
    description = "Part-DB is an Open source inventory management system for your electronic components";
    homepage = "https://docs.part-db.de/";
    changelog = "https://github.com/Part-DB/Part-DB-server/releases/tag/${src.rev}";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ felbinger ];
  };
})
```

> Local repository has been successfully created in /build/source/repository
> Finished composerRepositoryBuildHook
> buildPhase completed in 1 minutes 38 seconds
> Running phase: checkPhase
> @ nix { "action": "setPhase", "phase": "checkPhase" }
> Executing composerRepositoryCheckHook
> Setting COMPOSER_ROOT_VERSION to 1.14.5
> 
> ERROR: composer files validation failed
> 
> The validation of the composer.json failed.
> Make sure that the file composer.json is valid.
> 
> To address the issue efficiently, follow one of these steps:
>   1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
>   2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.asteroid-filterbanks: fix build
Date: Thu, 28 Nov 2024 14:14:29 +0000
Message-ID: <359359.rc1862272675@nixpkgs.nixlore.dev>
In-Reply-To: <359359.rc1859214986@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev> <359359.rc1859214986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359#discussion_r1862272675
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
> @@ -36,7 +35,6 @@ buildPythonPackage rec {
>      coverage
>      librosa
>      numpy
> -    pre-commit
>      pytest
>      scipy
>      torch

`pytest` in `propagatedBuildInputs` propagates it as a runtime dependency.

We want `pytestCheckHook` in `nativeCheckInputs`, so that tests gets run after `installPhase`.

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.asteroid-filterbanks: fix build
Date: Thu, 28 Nov 2024 07:49:34 +0000
Message-ID: <359359.rc1861660222@nixpkgs.nixlore.dev>
In-Reply-To: <359359.rc1859214986@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev> <359359.rc1859214986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359#discussion_r1861660222
X-GitHub-Login: fabaff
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

`black` and `coverage` are not runtime dependencies. `typing-extensions` is one (https://github.com/asteroid-team/asteroid-filterbanks/blob/v0.4.0/setup.py#L37). I guess that there was no failure because `typing-extensions` is pulled-in by other module.

Also, it looks like that `pytest` is misplaced.

```text
  nativeCheckInputs = [
    pytestCheckHook
  ];
```

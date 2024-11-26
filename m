From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.asteroid-filterbanks: fix build
Date: Tue, 26 Nov 2024 20:57:27 +0000
Message-ID: <359359.rc1859214986@nixpkgs.nixlore.dev>
In-Reply-To: <359359.patch.3430b30d190f@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev> <359359.patch.3430b30d190f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359#discussion_r1859214986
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

Looks like that more of the linting modules could be removed, see https://github.com/asteroid-team/asteroid-filterbanks/blob/v0.4.0/setup.py#L37.

While you are on it...could you please move `librosa` and `scipy` into `optional-dependencies`?

```text
  optional-dependencies = {
    all = [
      librosa
      scipy
    ];
  };
```

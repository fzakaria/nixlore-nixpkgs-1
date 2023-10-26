From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 19:04:09 +0000
Message-ID: <263500.rc1373689936@nixpkgs.nixlore.dev>
In-Reply-To: <263500.patch.03170e3f52ca@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.patch.03170e3f52ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373689936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, keyutils, pytest-runner, pytest }:
> +{ lib, buildPythonPackage, cython, fetchFromGitHub, keyutils, pytest-runner, pytest }:

```suggestion
{ lib
, buildPythonPackage
, cython
, fetchFromGitHub
, keyutils
, pytestCheckHook
}:
```

Unfold the arguments, so they're one per line. This makes diffs easier to grok and results in fewer merge conflicts.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 09:32:01 +0000
Message-ID: <350041.rc1818022483@nixpkgs.nixlore.dev>
In-Reply-To: <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818022483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pythonOlder,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  stravalib,
> +  beautifulsoup4,
> +  setuptools,
> +  setuptools-scm,
> +}:

Choose a less random order, and note how I removed `arrow`.

```suggestion
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pythonOlder,
  
  # build-system
  setuptools,
  setuptools-scm,
  
  # dependencies
  stravalib,
  beautifulsoup4,
}:
```

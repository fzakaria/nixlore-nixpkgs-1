From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyinstaller: fix darwin build
Date: Sat, 28 Sep 2024 23:21:00 +0000
Message-ID: <345199.rc1779816405@nixpkgs.nixlore.dev>
In-Reply-To: <345199.patch.f11d291c2e43@nixpkgs.nixlore.dev>
References: <345199@nixpkgs.nixlore.dev> <345199.patch.f11d291c2e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345199#discussion_r1779816405
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
> @@ -34,10 +36,11 @@ buildPythonPackage rec {
>    dependencies = [
>      altgraph
>      packaging
> +    python312Packages.macholib

Is there a reason this has to be python312Packages specifically? If not, I think we could just import it as normal

```suggestion
    macholib
```

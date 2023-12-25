From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-currentuser: init at 0.6.1
Date: Mon, 25 Dec 2023 10:33:53 +0000
Message-ID: <276157.rc1436053353@nixpkgs.nixlore.dev>
In-Reply-To: <276157.patch.8ba22afa7e35@nixpkgs.nixlore.dev>
References: <276157@nixpkgs.nixlore.dev> <276157.patch.8ba22afa7e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276157#discussion_r1436053353
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-currentuser/default.nix b/pkgs/development/python-modules/django-currentuser/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pythonOlder
> +, django
> +, hatchling
> +}:
> +let
> +  version = "0.6.1";
> +in
> +buildPythonPackage {

You could use
```
buildPythonPackage rec {
  pname = "django-currentuser";
  version = "0.6.1";
  format = "pyproject";

  src = fetchFromGitHub {
    [...]
    rev = "v${version}";
```
instead of `let ... in`

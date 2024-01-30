From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Tue, 30 Jan 2024 23:48:33 +0000
Message-ID: <282358.rc1472127081@nixpkgs.nixlore.dev>
In-Reply-To: <282358.patch.da5ef4eb6a1b@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev> <282358.patch.da5ef4eb6a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#discussion_r1472127081
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -50,11 +50,21 @@ buildPythonPackage rec {
>      export HOME=$TMPDIR
>    '';
>  
> +  # We separate the tests from the package so that it does not depend on ruff.
> +  # We do not want all of the downstream packages that depend on pydantic-settings to also depend on ruff.
> +  doCheck = false;
> +  passthru.tests = {
> +    check = self.overridePythonAttrs {

```suggestion
    pytest = self.overridePythonAttrs {
```
is the convention I think.

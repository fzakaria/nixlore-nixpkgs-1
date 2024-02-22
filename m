From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.requests-gssapi: init at 1.2.3
Date: Thu, 22 Feb 2024 18:51:47 +0000
Message-ID: <288070.rc1499744669@nixpkgs.nixlore.dev>
In-Reply-To: <288070.patch.88409e950fac@nixpkgs.nixlore.dev>
References: <288070@nixpkgs.nixlore.dev> <288070.patch.88409e950fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288070#discussion_r1499744669
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-gssapi/default.nix b/pkgs/development/python-modules/requests-gssapi/default.nix
> @@ -0,0 +1,27 @@
> +{ fetchPypi
> +, lib
> +, python3Packages
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "requests-gssapi";
> +  version = "1.2.3";
> +  src = fetchPypi {

Upstream says Python > [3.8](https://github.com/pythongssapi/requests-gssapi/blob/main/pyproject.toml#L11).

```suggestion
  version = "1.2.3";
  pyproject = true;

  disabled = pythonOlder "3.8";

  src = fetchPypi {
```

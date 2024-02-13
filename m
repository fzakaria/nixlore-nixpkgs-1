From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.celery: disable failing test
Date: Tue, 13 Feb 2024 23:05:40 +0000
Message-ID: <285554.rc1488699141@nixpkgs.nixlore.dev>
In-Reply-To: <285554.patch.4e8a98c5352d@nixpkgs.nixlore.dev>
References: <285554@nixpkgs.nixlore.dev> <285554.patch.4e8a98c5352d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285554#discussion_r1488699141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
> @@ -79,6 +79,8 @@ buildPythonPackage rec {
>    disabledTests = [
>      "msgpack"
>      "test_check_privileges_no_fchown"
> +    # AssertionError: assert 3 == 0

```suggestion
    # seems to only fail on higher core counts
    # AssertionError: assert 3 == 0
```

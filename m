From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jenkinsapi: support new pytest
Date: Wed, 17 Apr 2024 17:26:59 +0000
Message-ID: <304651.rc1569205553@nixpkgs.nixlore.dev>
In-Reply-To: <304651.rc1568009071@nixpkgs.nixlore.dev>
References: <304651@nixpkgs.nixlore.dev> <304651.rc1568009071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304651#discussion_r1569205553
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -29,6 +34,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      pytz
>      requests
> +    setuptools

Actually, you need to search for `pkg_resources` which comes from `setuptools`. I think the `__init__.py` occurrence is ok because it's under a `try` and appears to be for development, but the launcher I'm not entirely sure about.

```
❯ rg -l pkg_resources result/
result/lib/python3.11/site-packages/jenkinsapi/utils/jenkins_launcher.py
result/lib/python3.11/site-packages/jenkinsapi/__init__.py
```

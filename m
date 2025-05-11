From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-q2: disable failing tests on darwin tests
Date: Sun, 11 May 2025 04:29:52 +0000
Message-ID: <405998.rc2083393062@nixpkgs.nixlore.dev>
In-Reply-To: <405998.rc2083383463@nixpkgs.nixlore.dev>
References: <405998@nixpkgs.nixlore.dev> <405998.rc2083383463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405998#discussion_r2083393062
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
> @@ -81,6 +81,37 @@ buildPythonPackage rec {
>    disabledTests = [
>      # requires a running mongodb
>      "test_mongo"
> +    # flaky / timing sensitive
> +    "test_max_rss"
> +    "test_recycle"
> +    "test_timeout"
> +    # requires network access

This pops up during these specific tests (see the [hydra log](https://cache.nixos.org/log/ba2d5sfcwlnkvrk7jfpif03drzh159mv-python3.13-django-q2-1.7.6.drv)):

> UserWarning: Retry and timeout are misconfigured. Set retry larger than timeout,failure to do so will cause the tasks to be retriggered before completion.See https://django-q2.readthedocs.io/en/master/configure.html#retry for details.

And these three test failures are all cases of:
```sh
>       assert s.reincarnations == 1
E       assert 0 == 1
E        +  where 0 = <django_q.cluster.Sentinel object at 0x10558ee50>.reincarnations
```
The pattern of failures varies depending on the host machine's speed, thus flaky.

(And yes, I tested several times.)

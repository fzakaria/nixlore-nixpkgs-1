From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-q2: disable failing tests on darwin tests
Date: Mon, 12 May 2025 09:06:50 +0000
Message-ID: <405998.rc2084201700@nixpkgs.nixlore.dev>
In-Reply-To: <405998.rc2083383463@nixpkgs.nixlore.dev>
References: <405998@nixpkgs.nixlore.dev> <405998.rc2083383463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405998#discussion_r2084201700
X-GitHub-Login: SuperSandro2000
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

The local networking for darwin should fix some of the tests. I retested this locally and pushed a version which disables less tests.

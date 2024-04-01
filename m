From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fontbakery: fix build failures
Date: Mon, 01 Apr 2024 02:42:32 +0000
Message-ID: <300400.rc1545906575@nixpkgs.nixlore.dev>
In-Reply-To: <300400.rc1545530530@nixpkgs.nixlore.dev>
References: <300400@nixpkgs.nixlore.dev> <300400.rc1545530530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300400#discussion_r1545906575
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, setuptools-scm
> +, youseedee
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gfsubsets";
> +  version = "2024.2.5";
> +  gitTag = "v2024.02.05";

It's used below in `meta.changelog`:

```
changelog = "https://github.com/googlefonts/nam-files/releases/tag/${gitTag}";
```

Unfortunately because of upstream's chosen versioning scheme, the git tag and PyPI versions don't match. I didn't want to try and craft some complicated expression to predict the git tag from the PyPI version or vice versa, I was intending to just use this variable here as a reminder to keep these two versions in sync with each other in future.

Admittedly, that means the normal Python package update script won't work correctly on this package. I'm not sure what the best solution is in this case.

Given that the release notes on Github contain very little useful information, maybe the simplest option is to just leave `meta.changelog` unspecified?

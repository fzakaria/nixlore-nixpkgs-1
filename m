From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leftwm-theme: init at 0.1.2, leftwm-config: init at 0-unstable-2024-03-23
Date: Fri, 05 Jul 2024 08:02:43 +0000
Message-ID: <317805.rc1666475689@nixpkgs.nixlore.dev>
In-Reply-To: <317805.patch.8f8d42c893e8@nixpkgs.nixlore.dev>
References: <317805@nixpkgs.nixlore.dev> <317805.patch.8f8d42c893e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317805#discussion_r1666475689
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -2,16 +2,16 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "leftwm";
> -    repo = pname;
> -    rev = "7f2292f91f31d14a30d49372198c0e7cbe183223";
> -    sha256 = "sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=";
> +    repo = "leftwm-theme";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=";

You didn't update the hash here when you bumped the version.

```
error: hash mismatch in fixed-output derivation '/nix/store/5q2c69aqk8jl0830588sqr07004l80ss-source.drv':
         specified: sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=
            got:    sha256-JCNpgdV4v0DzRmELAv+UwPAZ7O2V0KI4t8zirhhQshA=
error: 1 dependencies of derivation '/nix/store/86c92zvq6cnsw6byvr3m6fzknnaqkcbl-leftwm-theme-0.1.2-vendor.tar.gz.drv' failed to build
```

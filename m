From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Wed, 28 May 2025 16:21:08 +0000
Message-ID: <411775.rc2112294578@nixpkgs.nixlore.dev>
In-Reply-To: <411775.patch.9b36201b947b@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev> <411775.patch.9b36201b947b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#discussion_r2112294578
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -51,6 +51,11 @@ noBrokenSymlinks() {
>        symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
>      fi
>  
> +    if [[ $symlinkTarget = /build/* ]]; then

Is there a better way to refer to the build directory than hardcoding `/build`? Running `env` in a stdenv.derivation have the following vars pointing to `/build`:

```
PWD=/build
TEMPDIR=/build
TMPDIR=/build
TEMP=/build
NIX_BUILD_TOP=/build
TMP=/build
```

I'm also reminded of https://github.com/nixos/nixpkgs/issues/189691.

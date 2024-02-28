From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.amaranth: 0.4.dev197+g11d5bb1 -> 0.4.3 (and co)
Date: Wed, 28 Feb 2024 15:12:21 +0000
Message-ID: <292102.rc1506125086@nixpkgs.nixlore.dev>
In-Reply-To: <292102.patch.36319f07f62b@nixpkgs.nixlore.dev>
References: <292102@nixpkgs.nixlore.dev> <292102.patch.36319f07f62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292102#discussion_r1506125086
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdm-backend/setup-hook.sh b/pkgs/development/python-modules/pdm-backend/setup-hook.sh
> @@ -1,8 +1,8 @@
> -version-pretend-hook() {
> -  echo "Setting PDM_BUILD_SCM_VERSION to $version"
> -  export PDM_BUILD_SCM_VERSION=$version
> +pdm-version-pretend-hook() {
> +  echo "Defaulting PDM_BUILD_SCM_VERSION to $version"
> +  export PDM_BUILD_SCM_VERSION="${PDM_BUILD_SCM_VERSION:-$version}"

The `setuptools-scm` hook does this.

```
    if [ -z "$dontPretendSetuptoolsSCMVersion" -a -z "$SETUPTOOLS_SCM_PRETEND_VERSION" ]; then
        echo Setting SETUPTOOLS_SCM_PRETEND_VERSION to $version
        export SETUPTOOLS_SCM_PRETEND_VERSION="$version"
    fi
```

Checking `dontPretendSetuptoolsSCMVersion` would be redundant, but I think I prefer the if-clause to the default construction used.

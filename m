From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Sat, 02 Dec 2023 20:24:44 +0000
Message-ID: <271387.rc1412865242@nixpkgs.nixlore.dev>
In-Reply-To: <271387.rc1412848592@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev> <271387.rc1412848592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#discussion_r1412865242
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
> @@ -6,28 +6,22 @@
> [...]
> +python3.pkgs.buildPythonApplication (finalAttrs: {
>    pname = "pyspread";
>    version = "2.2.2";
>    src = fetchPypi {
> -    inherit pname version;
> +    pname = "pyspread";
> +    inherit (finalAttrs) version;
>      hash = "sha256-vbBu/dMXQf14F7qWvyHX5T8/AkjeZhaQt1eQ6Nidpsc=";

In `xrootd.passthru.tests.test-xrdcp`, I pass a `version` to the FOD that consists of `<xrootd version from finalAttrs>-<xrootd drv hash from finalAttrs>` to make it rebuilds everytime `xrootd` gets rebuild.

The `version` trick might also be suitable for source FODs. However, for vendoring FODs, it could be a waste of time and space to rebuild when the vendorHash remains the same.

The ultimate solution might be a mechanism to generate automatic `passthru.tests` for all the FOD passed into `stdenv.mkDerivaiton`. Automatically-generated `passthru.tests` test cases could also be a way to run ShellCheck against build commands (#21166).

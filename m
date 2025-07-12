From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymodbustcp: init at 0.3.0
Date: Sat, 12 Jul 2025 09:21:24 +0000
Message-ID: <424357.rc2202467636@nixpkgs.nixlore.dev>
In-Reply-To: <424357.rc2202392902@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev> <424357.rc2202392902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357#discussion_r2202467636
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  fetchFromGitHub,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyModbusTCP";
> +  version = "0.3.0";
> +  format = "setuptools";

Building the package with
```
nix-build -E 'with import <nixpkgs> {}; python3Packages.callPackage ./default.nix {}'
```
doesn't work:
```
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/hv8xyk68b48ybj912m3a3kz904s0djas-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
error: Cannot build '/nix/store/njhsxx6h57a4dz72x52nzvhn0arlrw18-python3.13-pyModbusTCP-0.3.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lxl51drwiagg1s69n163dadc8yzdm52w-python3.13-pyModbusTCP-0.3.0-dist
         /nix/store/wcp33qb23brjffsri3sghabcdab622ws-python3.13-pyModbusTCP-0.3.0

```

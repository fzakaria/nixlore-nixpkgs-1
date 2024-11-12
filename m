From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nifty8: init at 8.5.2
Date: Tue, 12 Nov 2024 19:44:27 +0000
Message-ID: <331151.rc1838669269@nixpkgs.nixlore.dev>
In-Reply-To: <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
References: <331151@nixpkgs.nixlore.dev> <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331151#discussion_r1838669269
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ${mpi}/bin/mpiexec -n 2 --bind-to none python3 -m pytest test/test_mpi
> +
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "nifty8" ];
> +
> +  meta = {

Add broken = aarch64 or fix:
```
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
--------------------------------------------------------------------------
All nodes which are allocated for this job are already filled.
--------------------------------------------------------------------------
```

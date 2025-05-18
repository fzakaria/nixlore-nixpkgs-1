From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Sun, 18 May 2025 15:17:24 +0000
Message-ID: <407728.rc2094552987@nixpkgs.nixlore.dev>
In-Reply-To: <407728.patch.13c6d411e70e@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev> <407728.patch.13c6d411e70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#discussion_r2094552987
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
> @@ -1,6 +1,114 @@
> [...]
> +    + "\n"
> +    + "cd build";
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    make -j $NIX_BUILD_CORES test
> +    ./test-z3 -a
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck

    make -j $NIX_BUILD_CORES test
    ./test-z3 -a

    runHook postCheck
  '';
```
not strictly related to the update

Same applies for configurePhase.

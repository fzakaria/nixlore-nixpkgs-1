From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 15 Mar 2025 10:44:57 +0000
Message-ID: <374527.rc1996758744@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.2cb408c0b029@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.2cb408c0b029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1996758744
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  preConfigure = ''
> +    mkdir -pv $out/scip
> +    ln -sv ${scipopt-scip.src}/src/ $out/scip/src
> +    cmakeFlagsArray+=(
> +      "-DSCIPOptSuite_SOURCE_DIR=$out"
> +    )
> +  '';
> +

```suggestion
  doCheck = true;
```
You may need to put some test tools in `nativeCheckInputs` (valgrind?)

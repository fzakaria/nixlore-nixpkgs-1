From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Tue, 18 Mar 2025 16:19:31 +0000
Message-ID: <374527.rc2001446454@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.7046d4d07178@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.7046d4d07178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2001446454
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-zimpl/package.nix b/pkgs/by-name/sc/scipopt-zimpl/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    flex
> +  ];
> +
> +  buildInputs = [
> +    gmp
> +    zlib
> +  ];
> +

```suggestion
  doCheck = true;

  checkPhase = ''
    runHook preCheck
    pushd ../check
    ./check.sh ../build/bin/zimpl
    popd
    runHook postCheck
  '';
```
Test suite is a bit more tricky to run.

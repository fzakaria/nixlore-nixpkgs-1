From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mobroute, Mobsql, Transito: init at 0.5.0
Date: Mon, 18 Nov 2024 13:52:39 +0000
Message-ID: <319598.rc1846627296@nixpkgs.nixlore.dev>
In-Reply-To: <319598.patch.abb144839fb0@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev> <319598.patch.abb144839fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598#discussion_r1846627296
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    go test -failfast -p 1 -v -tags=sqlite_math_functions -buildvcs=false ./...

```suggestion
    go test -failfast -p 1 -v -tags=sqlite_math_functions -buildvcs=false ./...
    runHook postCheck
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mobroute, Mobsql, Transito: init at 0.5.0
Date: Mon, 18 Nov 2024 13:52:48 +0000
Message-ID: <319598.rc1846627525@nixpkgs.nixlore.dev>
In-Reply-To: <319598.patch.1c0273b58f07@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev> <319598.patch.1c0273b58f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598#discussion_r1846627525
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    go test -v ./...

```suggestion
    go test -v ./...
    runHook postCheck
```

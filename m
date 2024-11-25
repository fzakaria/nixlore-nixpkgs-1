From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: init at 0.64.0
Date: Mon, 25 Nov 2024 15:03:54 +0000
Message-ID: <359016.rc1856774808@nixpkgs.nixlore.dev>
In-Reply-To: <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
References: <359016@nixpkgs.nixlore.dev> <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359016#discussion_r1856774808
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/tsp-server" \
> +      --add-flags "$out/lib/typespec/packages/compiler/cmd/tsp-server.js"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = typespec;

```suggestion
    package = finalAttrs.finalPackage;
```

From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objfw: move passthru test to its own file
Date: Mon, 23 Dec 2024 16:41:04 +0000
Message-ID: <367625.rc1895940957@nixpkgs.nixlore.dev>
In-Reply-To: <367625.patch.e8c67697a225@nixpkgs.nixlore.dev>
References: <367625@nixpkgs.nixlore.dev> <367625.patch.e8c67697a225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367625#discussion_r1895940957
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -33,44 +33,7 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -      installPhase = ''
> -        runHook preInstall
> -        touch $out
> -        runHook postInstall
> -      '';
> -    };
> +    build-hello-world = (import ./test-build-and-run.nix) clangStdenv objfw writeTextDir;

```suggestion
    build-hello-world = import ./test-build-and-run.nix) { inherit clangStdenv objfw writeTextDir; };
```

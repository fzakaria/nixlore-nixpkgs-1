From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: add a smoke test
Date: Wed, 10 Apr 2024 03:11:17 +0000
Message-ID: <302949.rc1558777481@nixpkgs.nixlore.dev>
In-Reply-To: <302949.patch.46f5689c73b2@nixpkgs.nixlore.dev>
References: <302949@nixpkgs.nixlore.dev> <302949.patch.46f5689c73b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302949#discussion_r1558777481
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -155,11 +155,33 @@ let
> [...]
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    makeWrapper $unwrapped/bin/cling $out/bin/cling \
> +      --add-flags "$flags"
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    makeWrapper $unwrapped/bin/cling $out/bin/cling \
      --add-flags "$flags"

    runHook postBuild
  '';
```

When a phase (like `installPhase`) is overridden, it should start with `runHook preInstall` and end with `runHook postInstall`.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#new-packages

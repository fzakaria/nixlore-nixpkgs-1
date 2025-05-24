From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Fix missing pre/post hooks everywhere
Date: Sat, 24 May 2025 13:26:23 +0000
Message-ID: <318737.rc2105820459@nixpkgs.nixlore.dev>
In-Reply-To: <318737.patch.45991097c514@nixpkgs.nixlore.dev>
References: <318737@nixpkgs.nixlore.dev> <318737.patch.45991097c514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318737#discussion_r2105820459
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
> @@ -38,7 +38,11 @@ let
> [...]
>      doCheck = false;
>      patchPhase = ''
> +      runHook prePatch
> +
>        sed -i 's/Hello, world!/Hello, Nix!/g' src/hello.c
> +
> +      runHook postPatch
>      '';

```suggestion
    postPatch = ''
      sed -i 's/Hello, world!/Hello, Nix!/g' src/hello.c
    '';
```
Unless there is a specific reason the phase is overridden here.

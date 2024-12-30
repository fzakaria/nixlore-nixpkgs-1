From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 30 Dec 2024 16:36:38 +0000
Message-ID: <369283.rc1899662597@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1899662597
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,31 @@
> [...]
> +      version
> +    ];
> +    installPhase =
> +      let
> +        outDir = "$out/${pname}/${version}";
> +      in
> +      ''
> +        ${attrs.installPhase}

```suggestion
        runHook preInstall
```
Usually, setting `installPhase` in packages overrides the entirety of the builder's default `installPhase`. This should be replaced by a `preInstall` hook.

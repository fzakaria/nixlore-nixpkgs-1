From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snac2: 2.73 -> 2.74, cleanup, move to `pkgs/by-name`
Date: Fri, 21 Mar 2025 10:46:28 +0000
Message-ID: <391755.rc2007322041@nixpkgs.nixlore.dev>
In-Reply-To: <391755.patch.8c3e22fa403e@nixpkgs.nixlore.dev>
References: <391755@nixpkgs.nixlore.dev> <391755.patch.8c3e22fa403e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391755#discussion_r2007322041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snac2/package.nix b/pkgs/by-name/sn/snac2/package.nix
> @@ -35,21 +34,21 @@ stdenv.mkDerivation rec {
>      ]
>    );
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/snac";
```
Avoid re-using `meta.mainProgram` here.

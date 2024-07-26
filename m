From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Fri, 26 Jul 2024 07:06:58 +0000
Message-ID: <321056.rc1692607730@nixpkgs.nixlore.dev>
In-Reply-To: <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1692607730
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +}:
> +
> +let
> +  sources = callPackage ./sources.nix { };
> +in
> +assert lib.elem qtVersion [ "5" "6" ];
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = sources.qmplay2.pname + "-qt" + qtVersion;

Non-blocking nit: if I were writing this, I'd use
```suggestion
  pname = "${sources.qmplay2.pname}-qt${qtVersion}";
```

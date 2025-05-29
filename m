From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: 3.12.1 -> 3.13
Date: Thu, 29 May 2025 21:57:24 +0000
Message-ID: <412178.rc2114811270@nixpkgs.nixlore.dev>
In-Reply-To: <412178.patch.6e99fa330520@nixpkgs.nixlore.dev>
References: <412178@nixpkgs.nixlore.dev> <412178.patch.6e99fa330520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412178#discussion_r2114811270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>      # Use a location outside nix (must be writable)
>      substituteInPlace installer/rtg \
>        --replace-fail  '$THIS_DIR/rtg.cfg' '$HOME/.config/rtg-tools/rtg.cfg'  \
> -      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/lib/opendk/bin/java"' \
> +      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/bin/java"' \

```suggestion
      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${lib.getExe jdk}"' \
```
nit

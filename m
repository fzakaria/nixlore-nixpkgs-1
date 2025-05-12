From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: fix path to core executables for hap.py.
Date: Mon, 12 May 2025 14:55:55 +0000
Message-ID: <406276.rc2084875004@nixpkgs.nixlore.dev>
In-Reply-To: <406276.patch.023b50d066a5@nixpkgs.nixlore.dev>
References: <406276@nixpkgs.nixlore.dev> <406276.patch.023b50d066a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406276#discussion_r2084875004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
> @@ -44,11 +47,19 @@ stdenv.mkDerivation rec {
>      # Use a location outside nix (must be writable)
>      substituteInPlace installer/rtg \
>        --replace-fail  '$THIS_DIR/rtg.cfg' '$HOME/.config/rtg-tools/rtg.cfg'  \
> -      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/lib/openjdk/bin/java"'
> +      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/lib/opendk/bin/java"' \
> +      --replace-fail uname ${coreutils}/bin/uname \
> +      --replace awk ${gawk}/bin/awk \
> +      --replace "hostname -s" "${hostname}/bin/hostname -s"

```suggestion
      --replace-fail uname ${lib.getExe' coreutils "uname"} \
      --replace awk ${lib.getExe gawk} \
      --replace "hostname -s" "${lib.getExe hostname} -s"
```
nit

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zapret: 0-unstable-2024-07-16 -> 0-unstable-2024-08-01
Date: Thu, 22 Aug 2024 12:22:08 +0000
Message-ID: <331523.rc1726953093@nixpkgs.nixlore.dev>
In-Reply-To: <331523.patch.3e8fbb37ac19@nixpkgs.nixlore.dev>
References: <331523@nixpkgs.nixlore.dev> <331523.patch.3e8fbb37ac19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331523#discussion_r1726953093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -46,8 +46,9 @@ stdenv.mkDerivation {
>      cp $src/init.d/sysv/zapret $out/usr/share/zapret/init.d/sysv/init.d
>  
>      substituteInPlace $out/usr/share/zapret/init.d/sysv/functions \
> -      --replace "ZAPRET_BASE=\$(readlink -f \"\$EXEDIR/../..\")" "ZAPRET_BASE=$out/usr/share/zapret" \
> -      --replace ". \"\$ZAPRET_BASE/config\"" ""
> +      --replace "ZAPRET_BASE=\$(readlink -f \"\$EXEDIR/../..\")" "ZAPRET_BASE=$out/usr/share/zapret"

This should be --replace-fail

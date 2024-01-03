From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcoo: make deterministic and clean up
Date: Wed, 03 Jan 2024 21:08:57 +0000
Message-ID: <278530.rc1440953010@nixpkgs.nixlore.dev>
In-Reply-To: <278530.patch.ca8e544e4e3d@nixpkgs.nixlore.dev>
References: <278530@nixpkgs.nixlore.dev> <278530.patch.ca8e544e4e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278530#discussion_r1440953010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calcoo/default.nix b/pkgs/applications/misc/calcoo/default.nix
> @@ -39,20 +38,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    mkdir -p $out/bin $out/share/${pname}
> -    mv dist/lib/calcoo.jar $out/share/${pname}
> +    install -Dm644 dist/lib/calcoo.jar -t $out/share/calcoo
>  
> -    makeWrapper ${jdk}/bin/java $out/bin/calcoo \
> -    --add-flags "-jar $out/share/${pname}/calcoo.jar"
> +    makeWrapper ${jre}/bin/java $out/bin/calcoo \

As far as I remember, JRE is basically a stripped down JDK.
It makes any difference to use `jdk` here instead?

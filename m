From: "yuri-potatoq" <yuri-potatoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: use --suffix to runtime environment vars
Date: Sat, 22 Feb 2025 23:56:30 +0000
Message-ID: <384353.rc1966628381@nixpkgs.nixlore.dev>
In-Reply-To: <384353.rc1966625626@nixpkgs.nixlore.dev>
References: <384353@nixpkgs.nixlore.dev> <384353.rc1966625626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384353#discussion_r1966628381
X-GitHub-Login: yuri-potatoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maelstrom-clj/package.nix b/pkgs/by-name/ma/maelstrom-clj/package.nix
> @@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
>      makeWrapper ${jdk}/bin/java $out/bin/maelstrom \
>        --add-flags -Djava.awt.headless=true \
>        --add-flags "-jar $out/lib/maelstrom.jar" \
> -      --set PATH ${lib.makeBinPath runtimeDependencies}
> +      --set PATH ${lib.makeBinPath runtimeDependencies} \
> +      --suffix PATH : $PATH

Thanks for help me. Yeah, i'm sure, i tested, and i follow the principle as is described [here](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) for the suffix flag of makeWrapper.

> --prefix essentially hard-codes dependencies into the wrapper. They cannot be overridden without rebuilding the package.
> If dependencies should be resolved at runtime, use --suffix to append fallback values to PATH.

From: "yuri-potatoq" <yuri-potatoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: use --suffix to runtime environment vars
Date: Sun, 23 Feb 2025 00:38:22 +0000
Message-ID: <384353.rc1966635360@nixpkgs.nixlore.dev>
In-Reply-To: <384353.rc1966625626@nixpkgs.nixlore.dev>
References: <384353@nixpkgs.nixlore.dev> <384353.rc1966625626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384353#discussion_r1966635360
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

Thanks to clarify. I see how it was possible to work now. Maybe the PATH used was from my session at build time 😢, my bad.
Do you see any another way to invoke the CLI using user runtime PATH var? I don't `--suffix : PATH ${lib.makeBinPath runtimeDependencies}` will work as expected btw.

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: use --suffix to runtime environment vars
Date: Sun, 23 Feb 2025 00:06:55 +0000
Message-ID: <384353.rc1966629540@nixpkgs.nixlore.dev>
In-Reply-To: <384353.rc1966625626@nixpkgs.nixlore.dev>
References: <384353@nixpkgs.nixlore.dev> <384353.rc1966625626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384353#discussion_r1966629540
X-GitHub-Login: TomaSajt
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

It's important to note that `$PATH` is resolved while still inside the build environment.
This means that PATH first get overwritten by `--set` to be `runtimeDependencies` and then all the all the build-time tools found in `$PATH`, such as `gcc`, `grep`, `make` and all the `coreutils` binaries get appended to it.

I'm not sure how it's possibly working for you. It should not be able to find anything from the users's own runtime PATH.

Do you have an example where it didn't work before, but works after this change?

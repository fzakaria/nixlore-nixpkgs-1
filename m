From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: use --suffix to runtime environment vars
Date: Sat, 22 Feb 2025 23:38:51 +0000
Message-ID: <384353.rc1966625626@nixpkgs.nixlore.dev>
In-Reply-To: <384353.patch.2854307464ec@nixpkgs.nixlore.dev>
References: <384353@nixpkgs.nixlore.dev> <384353.patch.2854307464ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384353#discussion_r1966625626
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

Are you sure this does what you wanted? Did it work for you locally?

I would have thought
`--suffix : PATH ${lib.makeBinPath runtimeDependencies}`
was the solution.
(you can also use `--prefix` instead of `--suffix` if you want to make the runtime deps take precedence)

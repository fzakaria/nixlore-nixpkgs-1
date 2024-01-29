From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Mon, 29 Jan 2024 16:55:26 +0000
Message-ID: <282470.rc1469907282@nixpkgs.nixlore.dev>
In-Reply-To: <282470.rc1469025516@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.rc1469025516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1469907282
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    install -D ${peergos} $out/share/java/peergos.jar
> +    makeWrapper ${lib.getExe jre} $out/bin/peergos \
> +      --chdir $out/share/peergos/ \
> +      --add-flags "-jar $out/share/java/peergos.jar"
> +    mkdir -p $out/share/peergos/

looks like they have the `.so` file on repo and it's included into the .jar file - their [build.xml](https://github.com/Peergos/Peergos/blob/12ec589e841fd51233bff15d4d3eb27761efca15/build.xml#L81). It seems to be same file loaded into jar on every architecture and unpacked to current directory to use it. Altrough i'm not java expert and may be wrong. You're right, i'll remove the chdir and let unpack this file where they want.

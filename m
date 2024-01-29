From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Mon, 29 Jan 2024 03:27:38 +0000
Message-ID: <282470.rc1469040015@nixpkgs.nixlore.dev>
In-Reply-To: <282470.rc1469025516@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.rc1469025516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1469040015
X-GitHub-Login: dotlambda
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

The upstream behaviour is to create native-libs in cwd, so we should just go with that behavior until they fix it. Or is the problem that native-libs doesn't work on NixOS? Btw is native-libs downloaded from the internet or compiled on the machine?

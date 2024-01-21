From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Sun, 21 Jan 2024 16:41:28 +0000
Message-ID: <282470.rc1460984201@nixpkgs.nixlore.dev>
In-Reply-To: <282470.rc1460719803@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.rc1460719803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1460984201
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/peergos/default.nix b/pkgs/applications/networking/p2p/peergos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/java/
> +    cp $peergos $out/share/java/peergos.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/peergos --chdir $out/share/peergos/ --add-flags "-Djava.library.path=$out/share/peergos/native-lib/libtweetnacl.so -jar $out/share/java/peergos.jar"

Can we pass an environment variable or so to change the location of the file?

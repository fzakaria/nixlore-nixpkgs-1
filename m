From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Mon, 29 Jan 2024 17:44:12 +0000
Message-ID: <282470.rc1469974686@nixpkgs.nixlore.dev>
In-Reply-To: <282470.patch.bdb4a037270c@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.patch.bdb4a037270c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1469974686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -D ${peergos} $out/share/java/peergos.jar
> +    makeWrapper ${lib.getExe jre} $out/bin/${pname} \
> +      --add-flags "-jar -Djava.library.path=native-lib $out/share/java/${pname}.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  pname = "peergos";

Can we put that at the top?

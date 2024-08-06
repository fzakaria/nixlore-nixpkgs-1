From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Tue, 06 Aug 2024 11:16:42 +0000
Message-ID: <301914.rc1705359697@nixpkgs.nixlore.dev>
In-Reply-To: <301914.patch.b450e893b883@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev> <301914.patch.b450e893b883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#discussion_r1705359697
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jr/jreleaser-cli/package.nix b/pkgs/by-name/jr/jreleaser-cli/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/java/ $out/bin/
> +    cp $src $out/share/java/${pname}.jar
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +      --add-flags "-jar $out/share/java/${pname}.jar"
> +  '';
> +
> +  meta = with lib; {

the usage of `with lib;` should be reduced so please use lib.sourceTypes, lib.licenses and lib.maintainers instead

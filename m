From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiremock: add passthru.tests.version, use stdenvNoCC
Date: Tue, 02 Apr 2024 13:22:39 +0000
Message-ID: <300932.rc1547876813@nixpkgs.nixlore.dev>
In-Reply-To: <300932.rc1547821196@nixpkgs.nixlore.dev>
References: <300932@nixpkgs.nixlore.dev> <300932.rc1547821196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300932#discussion_r1547876813
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiremock/package.nix b/pkgs/by-name/wi/wiremock/package.nix
> @@ -15,25 +23,31 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p "$out"/{share/wiremock,bin}
> -    cp ${src} "$out/share/wiremock/wiremock.jar"
> +    cp ${finalAttrs.src} "$out/share/wiremock/wiremock.jar"
>  
> -    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \

Fixed, thanks for the review @wegank !

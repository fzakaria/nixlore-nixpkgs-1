From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiremock: add passthru.tests.version, use stdenvNoCC
Date: Tue, 02 Apr 2024 12:51:30 +0000
Message-ID: <300932.rc1547821196@nixpkgs.nixlore.dev>
In-Reply-To: <300932.patch.114975c18c7b@nixpkgs.nixlore.dev>
References: <300932@nixpkgs.nixlore.dev> <300932.patch.114975c18c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300932#discussion_r1547821196
X-GitHub-Login: wegank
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

```suggestion
    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.meta.mainProgram} \
```

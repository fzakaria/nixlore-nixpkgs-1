From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxguitar: fix start script
Date: Tue, 19 Nov 2024 16:43:51 +0000
Message-ID: <357246.rc1848706922@nixpkgs.nixlore.dev>
In-Reply-To: <357246.patch.63b1496a2ce3@nixpkgs.nixlore.dev>
References: <357246@nixpkgs.nixlore.dev> <357246.patch.63b1496a2ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357246#discussion_r1848706922
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -34,9 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ln -s $out/share $out/bin/share
> +  '';
>  
> +  postFixup = ''
>      wrapProgram $out/bin/tuxguitar \
> -      --set JAVA "${jre}/bin/java" \
> +      "''${gappsWrapperArgs[@]}" \
> +      --prefix PATH : ${lib.makeBinPath[ jre which ]} \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ jre which ]} \
```
To make `nixfmt` happy

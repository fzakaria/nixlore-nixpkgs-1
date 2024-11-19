From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxguitar: fix start script
Date: Tue, 19 Nov 2024 12:38:13 +0000
Message-ID: <357246.rc1848285525@nixpkgs.nixlore.dev>
In-Reply-To: <357246.patch.63b1496a2ce3@nixpkgs.nixlore.dev>
References: <357246@nixpkgs.nixlore.dev> <357246.patch.63b1496a2ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357246#discussion_r1848285525
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -36,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s $out/share $out/bin/share
>  
>      wrapProgram $out/bin/tuxguitar \
> -      --set JAVA "${jre}/bin/java" \
> +      --set PATH "$PATH:${jre}/bin" \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ jre which ]} \
      "${gappsWrapperArgs[@]}"
```
We can use `--prefix PATH` and `lib.makeBinPath` instead. We should also use the flags from `wrapGAppsHook3` here

From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: add proper plugin support
Date: Wed, 29 Jan 2025 14:43:36 +0000
Message-ID: <373148.rc1934020506@nixpkgs.nixlore.dev>
In-Reply-To: <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
References: <373148@nixpkgs.nixlore.dev> <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373148#discussion_r1934020506
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -25,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/lib
>      cp $src $out/lib/reposilite
>      makeWrapper ${jre_headless}/bin/java $out/bin/reposilite \
> -      --add-flags "-Xmx40m -jar $out/lib/reposilite"
> +      --add-flags "-Xmx40m -jar $out/lib/reposilite --plugin-directory ${pluginsDir}"

```suggestion
      --add-flags "-Xmx40m -jar $out/lib/reposilite ${lib.optionalString (plugins != [ ]) "--plugin-directory ${pluginsDir}"}
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: fix cross build
Date: Tue, 13 May 2025 10:40:26 +0000
Message-ID: <406714.rc2086502901@nixpkgs.nixlore.dev>
In-Reply-To: <406714.rc2086500792@nixpkgs.nixlore.dev>
References: <406714@nixpkgs.nixlore.dev> <406714.rc2086500792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406714#discussion_r2086502901
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -580,7 +584,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          cd $jre/lib/openjdk/jre/lib/security
>          rm cacerts
> -        perl ${./8/generate-cacerts.pl} $jre/lib/openjdk/jre/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
> +        perl ${./8/generate-cacerts.pl} ${
> +          if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
> +            "$jre/lib/openjdk/jre/bin/keytool"
> +          else
> +            "keytool"

From the build JDK added to nativeBuildInputs, yes. Another option would be to use the bootstrap jdk's keytool.

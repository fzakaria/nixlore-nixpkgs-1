From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Wed, 27 Nov 2024 00:15:08 +0000
Message-ID: <359451.rc1859466798@nixpkgs.nixlore.dev>
In-Reply-To: <359451.rc1859396741@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev> <359451.rc1859396741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#discussion_r1859466798
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apacheAnt/package.nix b/pkgs/by-name/ap/apacheAnt/package.nix
> @@ -16,66 +18,29 @@ stdenv.mkDerivation rec {
>      sha256 = "1l8say86bz9gxp4yy777z7nm4j6m905pg342li1aphc14p5grvwn";
>    };
>  
> +  postPatch = ''
> +    # Hard-code immutable paths
> +    substituteInPlace bin/ant \
> +      --replace-fail '$JAVA_HOME' '${jre.home}' \

From my testing, if we use `jdk`, that is the case, but setting it to `jdk` makes it difficult to use a different version of Java without overriding `ant`.

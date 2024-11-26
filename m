From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Tue, 26 Nov 2024 23:34:22 +0000
Message-ID: <359451.rc1859406842@nixpkgs.nixlore.dev>
In-Reply-To: <359451.rc1859396741@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev> <359451.rc1859396741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#discussion_r1859406842
X-GitHub-Login: TomaSajt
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

Also, will this change make it so that we don't actually need to add both jdk and ant into nativeBuildInputs when using ant?

Also also, `jdk` vs `jre`? (I'd say `jdk`)

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weka: enhance package
Date: Mon, 03 Mar 2025 03:13:30 +0000
Message-ID: <385618.rc1976823073@nixpkgs.nixlore.dev>
In-Reply-To: <385618.patch.a74746c0d847@nixpkgs.nixlore.dev>
References: <385618@nixpkgs.nixlore.dev> <385618.patch.a74746c0d847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385618#discussion_r1976823073
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/weka/default.nix b/pkgs/applications/science/math/weka/default.nix
> @@ -19,18 +23,70 @@ stdenv.mkDerivation rec {
> [...]
>  
>      makeWrapper ${jre}/bin/java $out/bin/weka \
>        --add-flags "-Xmx1000M -jar $out/share/weka/weka.jar"
> +
> +    makeWrapper ${jre}/bin/java $out/bin/weka-java \
> +      --add-flags "-Xmx1000M -cp $out/share/weka/weka.jar"
> +
> +    makeWrapper ${xdg-utils}/bin/xdg-open $out/bin/weka-doc \

xdg-open will not work on darwin, consider gating it behind `isLinux` or find a darwin equivalent

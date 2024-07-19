From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Fri, 19 Jul 2024 10:39:28 +0000
Message-ID: <295432.rc1684191090@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r2187920854@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r2187920854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1684191090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/$name/
> +    cp -r $src/* $out/$name/
> +
> +    makeWrapper "$out/$name/bin/dita" "$out/bin/dita" \
> +      --prefix PATH : "${lib.makeBinPath [ jdk17 ]}" \
> +      --set-default JDK_HOME "$jdk17" \

That wing work. You want to use a nix variable here

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yass: init at 2.5.0
Date: Mon, 31 Mar 2025 02:57:43 +0000
Message-ID: <393076.rc2020360165@nixpkgs.nixlore.dev>
In-Reply-To: <393076.patch.7b7513ed4cc5@nixpkgs.nixlore.dev>
References: <393076@nixpkgs.nixlore.dev> <393076.patch.7b7513ed4cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393076#discussion_r2020360165
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yass/package.nix b/pkgs/by-name/ya/yass/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${finalAttrs.pname}
> +
> +    cp release/${finalAttrs.pname}-${finalAttrs.version}.jar $out/share/${finalAttrs.pname}
> +
> +    makeWrapper ${lib.getExe openjdk8} $out/bin/${finalAttrs.pname} \
> +      --add-flags "-cp $out/share/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.jar yass.YassMain"

use of pname like this is discouraged.

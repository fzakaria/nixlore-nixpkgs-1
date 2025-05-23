From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: fix tray icon
Date: Fri, 23 May 2025 15:56:27 +0000
Message-ID: <387042.rc2104894110@nixpkgs.nixlore.dev>
In-Reply-To: <387042.rc1979929772@nixpkgs.nixlore.dev>
References: <387042@nixpkgs.nixlore.dev> <387042.rc1979929772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387042#discussion_r2104894110
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
> @@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    # Path to vips (otherwise it looks within the electron derivation)
>    postPatch = ''
> -    substituteInPlace src/main/services/image.ts --replace-fail "process.resourcesPath" "\"$out/share/ente-desktop/resources\""
> +    for file in src/main/services/image.ts src/main.ts
> +    do
> +      substituteInPlace $file --replace-fail "process.resourcesPath" "\"$out/share/ente-desktop/resources\""
> +    done

Actually that does not work, `$out` is not expanded anymore because you added single quotes and now no resource will be found because `$out` will be included literally. See https://github.com/NixOS/nixpkgs/pull/410214

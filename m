From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Sun, 10 Aug 2025 20:21:23 +0000
Message-ID: <420002.rc2265426976@nixpkgs.nixlore.dev>
In-Reply-To: <420002.rc2249949289@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.rc2249949289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2265426976
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -75,22 +75,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      --set-default mesa_glthread true \
> -      --add-flags $out/share/vintagestory/Vintagestory.dll
> +  preFixup =
> +    let
> +      wrapperFlags = lib.trim ''
> +        --prefix LD_LIBRARY_PATH : "${finalAttrs.runtimeLibs}" \
> +        --set-default mesa_glthread true
> +      '';

I figured I just did as much as possible in one fell swoop. This was duplicate, so I factored into a variable...

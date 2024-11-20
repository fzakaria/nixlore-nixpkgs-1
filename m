From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: fix build failure
Date: Wed, 20 Nov 2024 09:41:14 +0000
Message-ID: <357482.rc1849966041@nixpkgs.nixlore.dev>
In-Reply-To: <357482.rc1849673823@nixpkgs.nixlore.dev>
References: <357482@nixpkgs.nixlore.dev> <357482.rc1849673823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357482#discussion_r1849966041
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -67,12 +69,19 @@ rustPlatform.buildRustPackage rec {
>          --set-key="Categories" --set-value="Network;InstantMessaging;" \
>          $out/share/applications/cinny.desktop
>      '';
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapProgram "$out/bin/cinny" \
> +      --inherit-argv0 \
> +      --set-default WEBKIT_DISABLE_DMABUF_RENDERER "1"
> +      # --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libayatana-appindicator ]}" \

I tested this already, which is why it's commented out. I'll just remove the commented parts.

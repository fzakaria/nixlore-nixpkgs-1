From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Tue, 19 Nov 2024 10:27:23 +0000
Message-ID: <354555.rc1848074808@nixpkgs.nixlore.dev>
In-Reply-To: <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.patch.5ebcfc742d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1848074808
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    runHook preInstall
> +    install -D ../bin/SpaceCadetPinball -t ${darwinApp}/MacOS
> +    install -Dm644 ../Platform/macOS/SpaceCadetPinball.icns -t ${darwinApp}/Resources
> +    substitute ../Platform/macOS/Info.plist ${darwinApp}/Info.plist \
> +      --replace-fail CHANGEME_SW_VERSION ${version}
> +    echo -n "APPL????" > ${darwinApp}/PkgInfo
> +    runHook postInstall
> +  '';

This is an annoying quirk of how mkDerivation works here but this will not execute the hooks on non-Darwin because the installPhase will be an empty string there.

Are you sure the postInstall below actually runs?

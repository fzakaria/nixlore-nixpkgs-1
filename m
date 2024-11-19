From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] space-cadet-pinball: Improve packaging
Date: Tue, 19 Nov 2024 10:40:34 +0000
Message-ID: <354555.rc1848095370@nixpkgs.nixlore.dev>
In-Reply-To: <354555.rc1848074808@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev> <354555.rc1848074808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555#discussion_r1848095370
X-GitHub-Login: nadiaholmquist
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

As far as I can tell having built it in a NixOS VM just now, the postInstall does run as the assets seem to be copied to the output path as they should. Don't know if this is only a problem in some cases though?

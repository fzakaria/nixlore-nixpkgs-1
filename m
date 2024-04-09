From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: Get Darwin icon working
Date: Tue, 09 Apr 2024 15:56:06 +0000
Message-ID: <302846.rc1557902320@nixpkgs.nixlore.dev>
In-Reply-To: <302846.rc1557899398@nixpkgs.nixlore.dev>
References: <302846@nixpkgs.nixlore.dev> <302846.rc1557899398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302846#discussion_r1557902320
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -75,9 +94,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --prefix PATH : ${lib.makeBinPath [ yad ]}
> +  ''
> +  # Install App Bundle, wrap regular binary into bundle's binary to get the icon working
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir $out/Applications
> +    mv dosbox-x.app $out/Applications/
> +    mv $out/bin/dosbox-x $out/Applications/dosbox-x.app/Contents/MacOS/dosbox-x
> +    makeWrapper $out/Applications/dosbox-x.app/Contents/MacOS/dosbox-x $out/bin/dosbox-x

Because a symlink doesn't get the icon working, due to how that stuff works on Darwin. :slightly_frowning_face: 

And the issue report was specifically about the missing icon. This way, both `open -a /path/to/dosbox-x.app` and `dosbox-x` will have the icon.

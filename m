From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: Get Darwin icon working
Date: Tue, 09 Apr 2024 15:54:20 +0000
Message-ID: <302846.rc1557899398@nixpkgs.nixlore.dev>
In-Reply-To: <302846.patch.adbdc6020070@nixpkgs.nixlore.dev>
References: <302846@nixpkgs.nixlore.dev> <302846.patch.adbdc6020070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302846#discussion_r1557899398
X-GitHub-Login: SuperSandro2000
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

Stupid question: Why not use a symlink?

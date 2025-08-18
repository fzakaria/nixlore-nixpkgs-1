From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Mon, 18 Aug 2025 21:40:50 +0000
Message-ID: <408544.rc2283559113@nixpkgs.nixlore.dev>
In-Reply-To: <408544.rc2225411289@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.rc2225411289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2283559113
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -25,11 +27,14 @@ flutter327.buildFlutterApplication rec {
> [...]
> +    killall
> +    piper-tts
>    ];
>  
>    postInstall = ''
>      install -D flatpak/com.mikeasoft.pied.desktop -t $out/share/applications
>      install -D flatpak/com.mikeasoft.pied.png -t $out/share/pixmaps
> +    ln -s ${piper-tts}/bin/piper $out/bin/piper

https://nixos.org/manual/nixpkgs/unstable/#fun-wrapProgram

Add `makeBinaryWrapper` to `nativeBuildInputs`, and then use `wrapProgram` to create the wrapper, you can grep the nixpkgs repo to find examples.

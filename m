From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Wed, 21 May 2025 20:28:05 +0000
Message-ID: <408544.rc2101106602@nixpkgs.nixlore.dev>
In-Reply-To: <408544.r2858995801@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.r2858995801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2101106602
X-GitHub-Login: pinage404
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

there is a function to get the binary path : `lib.getExe`

also, for scripts and documentation, personnaly, i prefer long option rather than short one when available

```suggestion
    ln --symbolic ${lib.getExe piper-tts} $out/bin/piper
```

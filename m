From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video,decklink: 12.5a15 -> 12.9a3
Date: Tue, 16 Apr 2024 20:25:14 +0000
Message-ID: <304621.rc1567903078@nixpkgs.nixlore.dev>
In-Reply-To: <304621.patch.4be3af3783a7@nixpkgs.nixlore.dev>
References: <304621@nixpkgs.nixlore.dev> <304621.patch.4be3af3783a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304621#discussion_r1567903078
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -17,9 +18,24 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-/erUVYjpTuyaQaCSzSxwKgNocxijc1uNaUjnrJEMa6g=";
> +    })
> +  ];
> +
> +
>    postUnpack = ''
> -    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}/other/${stdenv.hostPlatform.uname.processor}/desktopvideo-${version}-${stdenv.hostPlatform.uname.processor}.tar.gz
> +    tar xf Blackmagic_Desktop_Video_Linux_${lib.head (lib.splitString "a" version)}/other/${stdenv.hostPlatform.uname.processor}/desktopvideo-${version}-${stdenv.hostPlatform.uname.processor}.tar.gz

possibly extract the uname stuff to a let statement with separate variable for it, to improve clarity here.

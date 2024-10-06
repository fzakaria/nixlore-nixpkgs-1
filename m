From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: add conditional webview fix
Date: Sun, 06 Oct 2024 16:57:23 +0000
Message-ID: <346878.rc1789167414@nixpkgs.nixlore.dev>
In-Reply-To: <346878.patch.2f36cbcdda1c@nixpkgs.nixlore.dev>
References: <346878@nixpkgs.nixlore.dev> <346878.patch.2f36cbcdda1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346878#discussion_r1789167414
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -153,14 +156,14 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper $out/Applications/zoom.us.app/Contents/MacOS/zoom.us $out/bin/zoom
>    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
>      # Desktop File
>      substituteInPlace $out/share/applications/Zoom.desktop \
>          --replace-fail "Exec=/usr/bin/zoom" "Exec=$out/bin/zoom"
>  
> -    for i in aomhost zopen zoom ZoomLauncher ZoomWebviewHost; do
> +    for i in aomhost zopen zoom ZoomLauncher ${webviewHostFixup "ZoomWebviewHost"}; do

Does the build fail because `ZoomWebviewHost` doesn’t exist in older versions? If so, would it be simpler to add a `[ -f $out/opt/zoom/$i ]` condition?

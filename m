From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Tue, 26 Mar 2024 07:58:41 +0000
Message-ID: <296454.rc1538735205@nixpkgs.nixlore.dev>
In-Reply-To: <296454.patch.dbb6796cd4a8@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev> <296454.patch.dbb6796cd4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#discussion_r1538735205
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
> @@ -49,50 +52,38 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    mkdir $out/bin
> -    ln -s $out/opt/TETR.IO/TETR.IO $out/bin/
> +    ln -s $out/opt/TETR.IO/TETR.IO $out/bin/tetrio
>  
>      substituteInPlace $out/share/applications/TETR.IO.desktop \
> -      --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=\"$out/opt/TETR.IO/TETR.IO\""
> +      --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=tetrio"

Desktop file didn't work for me with this. (because tetrio is not on the path when i build it with nix build)
```suggestion
      --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=\"$out/bin/tetrio\""
```

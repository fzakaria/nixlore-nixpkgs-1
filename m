From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Mon, 25 Mar 2024 10:11:23 +0000
Message-ID: <296454.rc1537346702@nixpkgs.nixlore.dev>
In-Reply-To: <296454.patch.dbb6796cd4a8@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev> <296454.patch.dbb6796cd4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#discussion_r1537346702
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tetrio-desktop/default.nix b/pkgs/games/tetrio-desktop/default.nix
> @@ -64,10 +64,10 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir $out/bin
> -    ln -s $out/opt/TETR.IO/tetrio-desktop $out/bin/
> +    ln -s $out/opt/TETR.IO/TETR.IO $out/bin/
>  
> -    substituteInPlace $out/share/applications/tetrio-desktop.desktop \
> -      --replace "Exec=\"/opt/TETR.IO/tetrio-desktop\"" "Exec=\"$out/opt/TETR.IO/tetrio-desktop\""
> +    substituteInPlace $out/share/applications/TETR.IO.desktop \
> +      --replace "Exec=/opt/TETR.IO/TETR.IO" "Exec=\"$out/opt/TETR.IO/TETR.IO\""

```suggestion
      --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=\"$out/opt/TETR.IO/TETR.IO\""
```

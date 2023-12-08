From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Fri, 08 Dec 2023 09:33:42 +0000
Message-ID: <266102.rc1420174637@nixpkgs.nixlore.dev>
In-Reply-To: <266102.rc1419931300@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.rc1419931300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1420174637
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/wifi-qr.desktop \
> +      --replace "Exec=sh -c 'wifi-qr -g'" "Exec=$out/bin/wifi-qr -g" \
> +      --replace "Exec=sh -c 'wifi-qr -q'" "Exec=$out/bin/wifi-qr -q" \
> +      --replace "Exec=sh -c 'wifi-qr -p'" "Exec=$out/bin/wifi-qr -p" \
> +      --replace "Exec=sh -c 'wifi-qr -c'" "Exec=$out/bin/wifi-qr -c" \
> +      --replace "Icon=wifi-qr.svg" "Icon=wifi-qr"

not too sure about the `sed`, but referring to the store in desktop.entries should be avoided. DEs like gnome like to copy the desktop entries to to a separate folder to mark them for automatic startup, which will be a problem once the binary gets garbage collected. Please rely on PATH lookup instead. Luckily `sh` is one of the two binaries guaranteed on nixos.
```suggestion
    substituteInPlace src/wifi-qr.desktop \
      --replace "Icon=wifi-qr.svg" "Icon=wifi-qr"
```

From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian requires Electron 25 now EOL
Date: Fri, 22 Dec 2023 14:40:22 +0000
Message-ID: <273611.c1867761984@nixpkgs.nixlore.dev>
In-Reply-To: <273611@nixpkgs.nixlore.dev>
References: <273611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273611#issuecomment-1867761984
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case this is useful to anyone else, this is the workaround I’m using:
> 
> ```nix
> obsidian = throwIf (versionOlder "1.4.16" obsidian.version) "Obsidian no longer requires EOL Electron" (
>   obsidian.override {
>     electron = electron_25.overrideAttrs (_: {
>       preFixup = "patchelf --add-needed ${libglvnd}/lib/libEGL.so.1 $out/bin/electron"; # NixOS/nixpkgs#272912
>       meta.knownVulnerabilities = [ ]; # NixOS/nixpkgs#273611
>     });
>   }
> );
> ```

Thanks for this patch, this at least fixes the error log containing many `Could not dlopen native EGL: libEGL.so.1`s when running obsidian from the terminal.
Obsidian now however seems to quit when I try to open my vault, so I still have to use 1.4.15...

#### EDIT

After a reboot obsidian now seems to start as usual, but the UI consist out of a white and grey shades & a long [error log](https://pastebin.com/Sr9LY19H) appears...

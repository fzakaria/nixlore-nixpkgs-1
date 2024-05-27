From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Mon, 27 May 2024 15:24:58 +0000
Message-ID: <312268.c2133693550@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2133693550
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This caused a build failure for me:
> 
> ```
> A definition for option `programs.steam.fontPackages."[definition 1-entry 24]"' is not of type `package'. Definition values:
>        - In `/nix/store/mw4dx9syd793x0s5z4rq88mrh2i65vxm-source/nixos/modules/programs/steam.nix': "/nix/store/r4qnpfh6s2s6d0kw938syll5pp3gy76c-ghostscript-with-X-10.02.1/share/ghostscript/fonts
> ```
> 
> probably caused by my config:
> 
> ```
> fonts = {
>     enableGhostscriptFonts = true;
> }
> ```
> 
> Which adds
> 
> ```
> config = mkIf config.fonts.enableGhostscriptFonts {
>     fonts.packages = [ "${pkgs.ghostscript}/share/ghostscript/fonts" ];
>   };
> ```
> 
> [source](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/config/fonts/ghostscript.nix)

I found it a history of 17 years not changed……

https://github.com/NixOS/nixpkgs/commit/94b7b9377ce6c25ac64bef7982a31d5f6c15ff8d

Do we really need to use it like these today in 2024...... CC @edolstra

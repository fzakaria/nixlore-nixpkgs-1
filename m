From: "nikonico" <nikonico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Tue, 16 Apr 2024 20:26:58 +0000
Message-ID: <264531.c2059869156@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-2059869156
X-GitHub-Login: nikonico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, this overlay works, without any wayland electron artifacts, and **without any search index error**:
> 
> ```nix
> logseq = prev.logseq.overrideAttrs (oldAttrs: {
>   postFixup = ''
>     makeWrapper ${prev.electron_27}/bin/electron $out/bin/${oldAttrs.pname} \
>       --add-flags $out/share/${oldAttrs.pname}/resources/app \
>       --add-flags "--use-gl=desktop" \
>       --prefix LD_LIBRARY_PATH : "${prev.lib.makeLibraryPath [prev.stdenv.cc.cc.lib]}"
>   '';
> });
> ```
> 
> There was a mismatch between the node versions used by the latest electron (28) and the sqlite3 lib used by logseq.

Hi,

I'm just a beginner with NixOS and I'm having the same issue that you had. I tried create a flake overrides.nix that I'm importing. Is this the correct way to do it?

Thanks for your help,

Here's my flake
```
{ pkgs, ... }:

{
  nixpkgs.overlays = [
    (self: super: {
      logseq = super.logseq.overrideAttrs (oldAttrs: {
        postFixup = ''
          makeWrapper ${super.electron_27}/bin/electron $out/bin/${oldAttrs.pname} \
            --add-flags $out/share/${oldAttrs.pname}/resources/app \
            --add-flags "--use-gl=desktop" \
            --prefix LD_LIBRARY_PATH : "${super.lib.makeLibraryPath [super.stdenv.cc.cc.lib]}"
        '';
      });
    })
  ];
}
```

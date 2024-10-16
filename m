From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vintage story fails to capture mouse on wayland
Date: Wed, 16 Oct 2024 15:23:39 +0000
Message-ID: <265817.c2417162175@nixpkgs.nixlore.dev>
In-Reply-To: <265817@nixpkgs.nixlore.dev>
References: <265817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265817#issuecomment-2417162175
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've found [the solution](https://dnr.im/tech/broken-cursors/)! I added the following to my config and now the cursor disappears when it should, the cursor changes to the ingame cursor instead of the system cursor, and mouselook works without enabling "Direct mouse mode".
> 
> ```
> nixpkgs.overlays = [ (final: prev: {
>   vintagestory = prev.vintagestory.overrideAttrs (old: {
>     preFixup = builtins.replaceStrings
>       ["--prefix LD_LIBRARY_PATH"]
>       ["--set LD_PRELOAD ${final.xorg.libXcursor}/lib/libXcursor.so.1 --prefix LD_LIBRARY_PATH"]
>       old.preFixup;
>   });
> })];
> ```

https://github.com/NixOS/nixpkgs/pull/349063

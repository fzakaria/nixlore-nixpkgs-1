From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 05:37:04 +0000
Message-ID: <315149.c2134381436@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134381436
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, given that using "non-standard" fonts in steam is probably a niche use case, the current implementation of this PR reaches a better balance between correctness (or use case coverage) and module complexity. Just my two cents.

I agree, that using "non-standard" fonts is a niche use case. But to support them is not very complex. As you can see in <https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134374297>, it only adds 8 lines of code to create `steamFonts`:
```nix
let
  ...
  steamFontsDir = pkgs.symlinkJoin {
    name = "steam-fonts-dir";
    paths = cfg.fontPackages;
  };
  steamFonts = pkgs.runCommand "steam-fonts" { preferLocalBuild = true; } ''
    mkdir -p "$out/share"
    ln -s "${steamFontsDir}" "$out/share/fonts"
  '';
...
```

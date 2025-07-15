From: "tolgaerok" <tolgaerok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: symbola
Date: Tue, 15 Jul 2025 14:36:03 +0000
Message-ID: <425166.c3073884484@nixpkgs.nixlore.dev>
In-Reply-To: <425166@nixpkgs.nixlore.dev>
References: <425166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425166#issuecomment-3073884484
X-GitHub-Login: tolgaerok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i used a temporary fix:

```
   nixpkgs.overlays = [
      (self: super: {
        symbola = super.symbola.overrideAttrs (old: {
          src = builtins.path {
            # path = "/home/tolga/sources/symbola.zip";
            path = "/home/" + username + "/sources/symbola.zip";
            name = "symbola.zip";
          };
          dontUnpack = true;
          nativeBuildInputs = [ super.unzip ];
          installPhase = ''
            mkdir -p $out/share/fonts/truetype
            unzip $src '*.ttf' -d $out/share/fonts/truetype
          '';
        });
      })
    ];
```

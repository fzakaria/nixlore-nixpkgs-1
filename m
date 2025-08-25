From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/factorio: disable builting mods introduced with Factorio Space Age
Date: Mon, 25 Aug 2025 14:36:52 +0000
Message-ID: <392183.c3220559230@nixpkgs.nixlore.dev>
In-Reply-To: <392183@nixpkgs.nixlore.dev>
References: <392183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392183#issuecomment-3220559230
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I fixed it for me for now:

```nix
{ pkgs, ... }: {
  services.factorio = {
    enable = true;
    package = pkgs.factorio-headless.overrideAttrs (old: {
      installPhase = old.installPhase + ''
        rm -r $out/share/factorio/data/{elevated-rails,quality,space-age}
      '';
    });
  };
}
```

Seems like just deleting the mod directories makes the server not load them.

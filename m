From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reaper's "Show REAPER resource path in finder/explorer" button is non-functional
Date: Sun, 03 Aug 2025 18:26:46 +0000
Message-ID: <341752.c3148617333@nixpkgs.nixlore.dev>
In-Reply-To: <341752@nixpkgs.nixlore.dev>
References: <341752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341752#issuecomment-3148617333
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assuming you've got access to my derivation in your system already figured out, you can `overrideAttrs` like this

```nix
  (pkgs.reaper.overrideAttrs (prev: {
    postInstall =
        (prev.postInstall or "")
        + ''
          rm $out/opt/REAPER/libSwell.so
          ln -s ${pkgs.libswell}/lib/libSwell.so $out/opt/REAPER/libSwell.so
        '';
  }))
```
it's a little unfortunate because it forces a rebuild, but making a wrapper for it was more annoying than I wanted to deal with in my own config

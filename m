From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM astronaut theme does not work (not qt6 compatible?)
Date: Thu, 03 Oct 2024 16:21:51 +0000
Message-ID: <343702.c2391827290@nixpkgs.nixlore.dev>
In-Reply-To: <343702@nixpkgs.nixlore.dev>
References: <343702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343702#issuecomment-2391827290
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure that's just because nixOS expects you to pass in a string/bool/number and you're passing in a Path.

This snippet will probably work
```nix
  sddm-astronaut = pkgs.sddm-astronaut.override {
    themeConfig = {
      Background = toString ../../.config/pictures/wallhaven-pastel-island.png;
    };
  };
```

`toString` also keeps the gc info so you don't need to worry about your wallpaper derivation being collected.

From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no option to build mpv with jack support?
Date: Tue, 10 Jun 2025 14:21:19 +0000
Message-ID: <332845.c2959452678@nixpkgs.nixlore.dev>
In-Reply-To: <332845@nixpkgs.nixlore.dev>
References: <332845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332845#issuecomment-2959452678
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (pkgs.mpv.override { mpv = pkgs.mpv-unwrapped.override { jackaudioSupport = true; }; })

For anyone who doesn't know what to do with this, heres how to put it in an overlay:

```nix
nixpkgs.overlays = [
  (final: prev: {
    mpv = prev.mpv.override {
      mpv = prev.mpv-unwrapped.override {
        jackaudioSupport = true;
      };
    };
  })
];
```

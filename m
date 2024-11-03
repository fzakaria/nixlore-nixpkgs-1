From: "Teqed" <Teqed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: _7zz
Date: Sun, 03 Nov 2024 18:31:00 +0000
Message-ID: <353119.c2453521926@nixpkgs.nixlore.dev>
In-Reply-To: <353119@nixpkgs.nixlore.dev>
References: <353119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353119#issuecomment-2453521926
X-GitHub-Login: Teqed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would we override the packages that depend on this one to use the patched one until it gets into unstable, by the way?

@danwdart I did this by using two overrides. For example, Yazi depends on _7zip, so we can override Yazi to use an overridden _7zip. I'm also using the `config.programs.yazi` option so I provided the overridden Yazi package to it.

```nix
{ pkgs, ... }: {
  config.programs.yazi = {
    enable = true;
    package = pkgs.yazi.override {
      _7zz = (pkgs._7zz.override { useUasm = true; });
    };
  };
}
```

EDIT: Here's another example using an overlay, which will replace _7zip anywhere it's used.

```nix
{ ... }: {
  config.nixpkgs.overlays = [
    (final: prev: {
      _7zz = prev._7zz.override { useUasm = true; };
    })
  ];
}
```

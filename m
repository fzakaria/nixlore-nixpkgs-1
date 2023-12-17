From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Sun, 17 Dec 2023 23:05:39 +0000
Message-ID: <271483.c1859315714@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1859315714
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the `systemPackages` fix works for me. Adding the following module:
```
({ pkgs, ... }: {
  environment.systemPackages = [ pkgs.pkgsi686Linux.gperftools ];
})
```
and launch option:
```
LD_PRELOAD=$LD_PRELOAD:/run/current-system/sw/lib/libtcmalloc_minimal.so %command%
```
fixed the core dump crash.

I tried the override, thinking that maybe it didn't work for @ImUrX as written because it wasn't picking out the i686 version specifically:
```
  nixpkgs.overlays = [
    (final: prev: {
      steam = prev.steam.override {
        extraLibraries = pkgs: [ pkgs.pkgsi686Linux.gperftools ];
      };
    })
  ];
```
but this didn't work when I tried it. I don't know if the override is wrong, or if it needs to be somewhere else.

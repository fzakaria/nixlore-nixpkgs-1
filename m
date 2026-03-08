From: "x13-me" <x13-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: cannot find vscode installation
Date: Sun, 08 Mar 2026 16:46:35 +0000
Message-ID: <334253.c4019510329@nixpkgs.nixlore.dev>
In-Reply-To: <334253@nixpkgs.nixlore.dev>
References: <334253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334253#issuecomment-4019510329
X-GitHub-Login: x13-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm currently fixing this with an overlay
```nix
nixpkgs.overlays = [
    (final: prev: {
      github-desktop = prev.github-desktop.overrideAttrs (old: {
        postFixup = (old.postFixup or "") + ''
          sed -i 's|/usr/bin|/run/current-system/sw/bin|g' $out/opt/resources/app/renderer.js
        '';
      });
    })
  ];
```
this patches *all* the `/usr/bin` paths which don't resolve, to `/run/current-system-sw/bin` to closely mimic the expected behaviour.

is this something that could be upstreamed into nixpkgs?

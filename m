From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Sun, 06 Apr 2025 10:18:02 +0000
Message-ID: <395008.c2781348134@nixpkgs.nixlore.dev>
In-Reply-To: <395008@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#issuecomment-2781348134
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying the patch as below (which might not be correct):
```
#overlays/default.nix
{ ... }:

let
  addPatches =
    pkg: patches:
    pkg.overrideAttrs (oldAttrs: {
      patches = (oldAttrs.patches or [ ]) ++ patches;
    });
in
{
  # This one brings our custom packages from the 'pkgs' directory
  additions = final: _prev: import ../packages final.pkgs;

  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifications = final: prev: {
    foot = addPatches prev.foot [ ./foot-ctrl-c.patch ];
    boot.plymouth = addPatches prev.boot.plymouth [ ./plymouth-test.patch ];
  };
}
```
`systemctl poweroff`/`reboot` both still have the same result -- no Plymouth.

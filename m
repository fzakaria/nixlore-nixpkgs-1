From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Thu, 20 Feb 2025 17:53:14 +0000
Message-ID: <382612.c2672251786@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2672251786
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can those that are affected by this check whether this is an `electron-bin` vs `electron-source` thing?
Unlike `electron_33`, `electron_34` is only available as `electron-bin`.

An increasing amount of electron consumers in nixpkgs don't respect the usual nixpkgs `.override` pattern, so consider using the following overlays:

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      electron = final.electron-source.electron_33;
      electron_34 = final.electron-source.electron_33;
    })
  ];
}
```

and then to compare:

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      electron = final.electron_33-bin;
      electron_34 = final.electron_33-bin;
    })
  ];
}
```

Thanks.

Ref: #380429 #383706

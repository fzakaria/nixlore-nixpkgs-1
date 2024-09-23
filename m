From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Mon, 23 Sep 2024 16:51:15 +0000
Message-ID: <343806.c2368835641@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2368835641
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess this is a problem with a *mismatch* of the Mesa version between the one used by the system and for building the package rather than a bug in Mesa itself. This seems to fit the pattern so far as all of the issues you linked mention using an unstable package. I experience the same bug with launch unstable `youtube-music`, an Electron app, but the stable package is fine.

Currently `mesa` is at 24.0.7 on stable and at 24.2.2 on unstable. There was a minor update for mesa on unstable from 24.1 to 24.2 last month (see https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/development/libraries/mesa/common.nix), so this might be what launched the recently increased amount of problem reports.

To confirm the mismatch is the problem it'd be interesting if someone tried running the affected package unmodified, but on an unstable NixOS.

My guess stems from the fact that when I had problems with Vivaldi (which is based on Chromium) not starting in the past that I was able to fix by overriding the mesa input:

```nix
(pkgs.unstable.vivaldi.override { mesa = pkgs.mesa; })
```

If this is the problem, I guess it isn't actually be a bug or something nixpkgs could fix. Although noting somewhere that using unstable chromium/electron on a stable NixOS is problematic and providing an easy override for the mesa input would be helpful.

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx{11,17,19,20,21,22}: fix build when withWebKit is enabled
Date: Tue, 23 Apr 2024 19:49:23 +0000
Message-ID: <300573.r2018164989@nixpkgs.nixlore.dev>
In-Reply-To: <300573@nixpkgs.nixlore.dev>
References: <300573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300573#pullrequestreview-2018164989
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 300573` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

- bisq-desktop
- bluej
- cryptomator
- ganttproject-bin
- greenfoot
- jabref
- openjfx11 (javaPackages.openjfx11)
- openjfx (javaPackages.openjfx17 ,openjfx17)
- openjfx19 (javaPackages.openjfx19)
- openjfx20 (javaPackages.openjfx20)
- openjfx21 (javaPackages.openjfx21)
- openjfx22 (javaPackages.openjfx22)
- maptool
- mcaselector
- microsoft-identity-broker
- moneydance
- ns-usbloader
- olvid
- pattypan
- pdfsam-basic
- quark-goldleaf
- scenebuilder
- scenic-view
- sparrow
- sparrow-unwrapped

I also ran this in the environment:
```
nom-build --expr  'let pkgs = (import ./. { }); openjfx-pkgs = map (n: "openjfx${toString n}") [11 17 19 20 21 22]; in map (pkg: pkgs.${pkg}.override { withWebKit = true; }) openjfx-pkgs'
```
Everything built successfully.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

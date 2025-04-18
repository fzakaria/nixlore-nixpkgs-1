From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openloco
Date: Fri, 18 Apr 2025 20:45:00 +0000
Message-ID: <399794.c2816167521@nixpkgs.nixlore.dev>
In-Reply-To: <399794@nixpkgs.nixlore.dev>
References: <399794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399794#issuecomment-2816167521
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working by adding `libX11` back to the build:
``` nix
(openloco.overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ xorg.libX11 ];
}))
```

From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 24 Jun 2025 22:19:18 +0000
Message-ID: <313013.c3002043837@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3002043837
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up to now I've been running it via
`NIXPKGS_ALLOW_UNFREE=1 nix shell github:NixOS/nixpkgs/pull/313013/head#zelda64recomp --impure`

I instead tried (in an attempt to rule out things leaking in from being impure)
```
{ pkgs ? import (fetchTarball {
    # Pulls the PR branch tarball
    url = "https://github.com/NixOS/nixpkgs/archive/refs/pull/313013/head.tar.gz";
    sha256 = "sha256:092wx81xhrm5krgqkf03adszcqmwsp194j671xhxvzxg64755aqj";
  }) {
    config.allowUnfree = true;
  }
}:

pkgs.mkShell {
  name = "pr-313013-env";

  packages = [
    # Add packages from the PR here
    pkgs.zelda64recomp
  ];
}
```
And the error message changed slightly:
```
Failed to preload executable!
SDL Video Driver: x11
Segmentation fault (core dumped)
```
And on my Desktop:
```
Failed to preload executable!
SDL Video Driver: x11
<mod list>
Controller added: -1
Controller removed: 0
Segmentation fault (core dumped)
```
Now it's possible this is something weird due to my NixOS config, but honestly I have no idea what.

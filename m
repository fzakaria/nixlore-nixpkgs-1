From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install just Symbols Only Nerd Font
Date: Fri, 21 Jun 2024 08:14:28 +0000
Message-ID: <321263.c2182241837@nixpkgs.nixlore.dev>
In-Reply-To: <321263@nixpkgs.nixlore.dev>
References: <321263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321263#issuecomment-2182241837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the memory issues are related to this BTW: https://github.com/NixOS/nix/issues/7154 I personally set this in my config:

```nix
    # Ideally this should be true, but:
    # https://github.com/NixOS/nix/issues/7154
    boot.tmp.useTmpfs = false;
    # Use a tmpdir with unlimited space (as opposed to /tmp)
    systemd.services."nix-daemon".environment.TMPDIR = "/nix/tmp";
    systemd.tmpfiles.rules = [
      "d /nix/tmp 770 root nixbld" # Don't use it
    ];
```

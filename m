From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Sun, 29 Jun 2025 16:40:18 +0000
Message-ID: <421042.c3016845491@nixpkgs.nixlore.dev>
In-Reply-To: <421042@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#issuecomment-3016845491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running without ModemManager for a while. Not sure if that can be as easy removed, too.

```nix
  networkmanager = (prev.networkmanager.override {
    modemmanager = pkgs.emptyDirectory;
    openconnect = pkgs.emptyDirectory;
  }).overrideAttrs ({ mesonFlags, ... }: {
    mesonFlags = mesonFlags ++ [
      "-Dmodem_manager=false"
    ];
  });
```

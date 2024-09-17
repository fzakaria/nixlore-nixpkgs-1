From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth stopped showing presumable after the systemd 256 update
Date: Tue, 17 Sep 2024 09:40:08 +0000
Message-ID: <332812.c2355066767@nixpkgs.nixlore.dev>
In-Reply-To: <332812@nixpkgs.nixlore.dev>
References: <332812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332812#issuecomment-2355066767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

put the following into your configuration.nix and make sure to drop it after the next plymouth update.

```nix
nixpkgs.overlays = [
  (final: prev: {
    plymouth = prev.plymouth.overrideAttrs ({ src, ... }: {
      version = "24.004.60-unstable-2024-08-28";

      src = src.override {
        rev = "ea83580a6d66afd2b37877fc75248834fe530d99";
        hash = "sha256-GQzf756Y26aCXPyZL9r+UW7uo+wu8IXNgMeJkgFGWnA=";
      };
    });
  })
];
```

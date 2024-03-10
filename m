From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow overriding requireSigning/allowAddonSideload on wrapper
Date: Sun, 10 Mar 2024 01:15:55 +0000
Message-ID: <294369.c1987031823@nixpkgs.nixlore.dev>
In-Reply-To: <294369@nixpkgs.nixlore.dev>
References: <294369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294369#issuecomment-1987031823
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uh is this using it wrong?

```
  programs.firefox.package = pkgs.wrapFirefox pkgs.firefox-bin {
    requireSigning = false;
    allowAddonSideload = true;
  };
```

cuz [that](https://codeberg.org/kiara/cfg/src/commit/4a575458485463f1efaf68e25c9f1bc59de12d51/home-manager/kiara/firefox.nix#L7-L12) yielded me:

> error: function 'anonymous lambda' called with unexpected argument 'requireSigning'

From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.dirigera_platform: init at 2.6.4
Date: Sun, 24 Nov 2024 23:40:17 +0000
Message-ID: <350542.c2496337990@nixpkgs.nixlore.dev>
In-Reply-To: <350542@nixpkgs.nixlore.dev>
References: <350542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350542#issuecomment-2496337990
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the same, when I use this PR as overlay it works. But when I use the latest nixpkgs unstable it fails. I can't figure out why it doesn't work.

I'm currently using it with this overlay with no issues.

```nix
pkgs.python3Packages.callPackage (import "${
        pkgs.fetchFromGitHub {
            owner = "NixOS";
            repo = "nixpkgs";
            rev = "097750eab077606b000f2c68d44225f488073cb8";
            hash = "sha256-abRod/lwME8j9ADG44/FDD62ECN2qOkyqlgGp1FGalo=";
          }
        }/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix") { }
```

From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ncps: delete failing secretKeyPath assertion and wait for network-online.target
Date: Wed, 30 Apr 2025 18:04:38 +0000
Message-ID: <396901.c2842868170@nixpkgs.nixlore.dev>
In-Reply-To: <396901@nixpkgs.nixlore.dev>
References: <396901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396901#issuecomment-2842868170
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding in all the changes now, but having re-read the Nix module I believe the original
```nix
++ (lib.optional (cfg.cache.secretKeyPath != null) "--cache-secret-key-path='%d/secretKey'")
```
is actually correct, as this modules uses [systemd's LoadCredential](https://systemd.io/CREDENTIALS/), which is used is many other nix modules, and was discussed in #102397 as being a valid secrets storing method.

The secret is set [here](https://github.com/NixOS/nixpkgs/blob/af4b8db3de07e90fee483f94429f8c83a60ad751/nixos/modules/services/networking/ncps.nix#L260C1-L262C11).

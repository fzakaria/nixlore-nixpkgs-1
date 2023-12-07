From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap: init at unstable-2023-12-06
Date: Thu, 07 Dec 2023 12:23:43 +0000
Message-ID: <272596.c1845250588@nixpkgs.nixlore.dev>
In-Reply-To: <272596@nixpkgs.nixlore.dev>
References: <272596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272596#issuecomment-1845250588
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, according to the eval the problem is the `package.json`. Yarn2nix really has a bad default here.

```

       … while realising the context of path '/nix/store/2mk2q4p45ffv13raqh77fhr2syjq5lp9-source/package.json'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/lib/trivial.nix:313:24:

          312|   importJSON = path:
          313|     builtins.fromJSON (builtins.readFile path);
             |                        ^
          314|

       error: path '/nix/store/p1d8z3rsp3mmywlrlddm0lsdq64xnrsv-source.drv' is not valid
```

I think we need to import the `package.json` into nixpkgs and set `packageJSON` on the main derivation.

From: "speelbarrow" <speelbarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 22:45:51 +0000
Message-ID: <420528.c3814312618@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3814312618
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood might've jumped the gun. It compiles fine, and the main screen of the editor opens fine, but something happens during the project load process that causes:
```
malloc: *** error for object 0x15000044496e6f69: pointer being freed was not allocated
```
and then the whole app crashes. I tried with 4.5 and 4.6, same problem with both, and confirmed that the issue does not persist when I use the bundle they have on their official downloads page.

The overlay I've been using is:
```nix
godot = ((callPackage ((fetchFromGitHub {
  owner = "NixOS";
  repo = "nixpkgs";
  rev = "46d304577ab3fbb7a0242bca9824045aa8bb51fe";
  hash = "sha256-QecVtt9hWjJ74wn+Rzsk1Az8MTuk1GBBRyRCgMv6b/w=";
  sparseCheckout = ["pkgs/development/tools/godot"];
}).outPath + "/pkgs/development/tools/godot")) {}).godot; // or .godot_4_5
```

~~Will try building again without the sparse checkout, maybe that's the issue.~~ (it was not the issue)

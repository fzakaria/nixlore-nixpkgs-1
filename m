From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: init vanillatd and vanillara
Date: Sat, 04 Jan 2025 15:25:32 +0000
Message-ID: <370873.c2571333298@nixpkgs.nixlore.dev>
In-Reply-To: <370873@nixpkgs.nixlore.dev>
References: <370873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370873#issuecomment-2571333298
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try build the games by

```sh

# build Command & Conquer: Tiberian Dawn, unplayable unless add .mix files to your `~/Library/Application Support/Vanilla-Conquer/vanillatd`(macOS) or `~/.config/Vanilla-Conquer/vanillatd`(Linux)
nix-build -A vanillatd
# build Command & Conquer: Red Alert, unplayable unless add .mix files to your `~/Library/Application Support/Vanilla-Conquer/vanillara`(macOS) or `~/.config/Vanilla-Conquer/vanillara`(Linux)
nix-build -A vanillara 

# Playable game bundles as below:
# build Command & Conquer: Tiberian Dawn with official demo in it
NIXPKGS_ALLOW_UNFREE=1 nix-build --expr "(import ./. {}).vanillatd.withPackages (packages: [ packages.demo ])"
# build Command & Conquer: Red Alert with official demo in it
NIXPKGS_ALLOW_UNFREE=1 nix-build --expr "(import ./. {}).vanillara.withPackages (packages: [ packages.demo ])"
# build Command & Conquer: Red Alert with the freeware [CD release](https://web.archive.org/web/20080901183216/http://www.ea.com/redalert/news-detail.jsp?id=62)
NIXPKGS_ALLOW_UNFREE=1 nix-build --expr "(import ./. {}).vanillara.withPackages (packages: [ packages.retail ])"
```

If you have buy more Expansion Pack, add them in withPackages in strcture of
https://github.com/TheAssemblyArmada/Vanilla-Conquer/wiki/Installing-VanillaTD#final-directory-structure
https://github.com/TheAssemblyArmada/Vanilla-Conquer/wiki/Installing-VanillaRA#final-directory-structure

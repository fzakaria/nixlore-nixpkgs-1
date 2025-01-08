From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulseeffects-legacy
Date: Wed, 08 Jan 2025 23:24:30 +0000
Message-ID: <372240.c2578869184@nixpkgs.nixlore.dev>
In-Reply-To: <372240@nixpkgs.nixlore.dev>
References: <372240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372240#issuecomment-2578869184
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we discussed this in chat, I already started a first bisection pass and ended up finding a staging merge (fc9c33366b98237cc759cdd90ef6058f5a1cb9dd) breaking `pulseeffects-legacy`

  git bisect start '--first-parent'
```
git bisect start '--first-parent'
# status: waiting for both good and bad commits
# bad: [aafd5e399e42165b7192b57d1c79e8acf7ae278d] tpnote: 1.24.12 -> 1.25.1 (#372138)
git bisect bad aafd5e399e42165b7192b57d1c79e8acf7ae278d
# status: waiting for good commit(s), bad commit known
# good: [4a817d2083d6cd7068dc55511fbf90f84653b301] 24.05 is Vicuña
git bisect good 4a817d2083d6cd7068dc55511fbf90f84653b301
# good: [a5cfe012401cfebb4b2c28e74857b8ffe1402b4b] nixos/shairport-sync: Add pulse group also for pipewire (#341172)
git bisect good a5cfe012401cfebb4b2c28e74857b8ffe1402b4b
# good: [e37a9ddc0b131a5dfd4d426ac188db238d2e2478] v2ray-domain-list-community: 20241013063848 -> 20241112092643 (#356726)
git bisect good e37a9ddc0b131a5dfd4d426ac188db238d2e2478
# good: [5b296b3f7e3137e2534519c35b56e6800985bf5c] gopls: 0.16.2 -> 0.17.0 (#364911)
git bisect good 5b296b3f7e3137e2534519c35b56e6800985bf5c
# bad: [831ec770471104081922bf82ab077162ea22c6d9] distribution: 3.0.0-rc.1 -> 3.0.0-rc.2 (#366219)
git bisect bad 831ec770471104081922bf82ab077162ea22c6d9
# good: [5740050c0ccb6691e84033d7207a7d9a417045c1] ytdl-sub: 2024.12.4 -> 2024.12.14 (#366158)
git bisect good 5740050c0ccb6691e84033d7207a7d9a417045c1
# good: [97b30a8b203fdc31042bbbe50bd6c5fa0992380e] pyradio: 0.9.3.11.1 -> 0.9.3.11.3 (#365013)
git bisect good 97b30a8b203fdc31042bbbe50bd6c5fa0992380e
# bad: [5cd56afa180e94d4135cb5a3332b60fa448a6a21] stackit-cli: 0.19.0 -> 0.20.0 (#367820)
git bisect bad 5cd56afa180e94d4135cb5a3332b60fa448a6a21
# bad: [fc9c33366b98237cc759cdd90ef6058f5a1cb9dd] staging-next 2024-12-04 (#361878)
git bisect bad fc9c33366b98237cc759cdd90ef6058f5a1cb9dd
# good: [0607a970a92371ba5afefc16b8e317c79455edc2] python312Packages.clevercsv: 0.8.2 -> 0.8.3 (#367511)
git bisect good 0607a970a92371ba5afefc16b8e317c79455edc2
# good: [2c981cb787c10ec7d9f2781b247fe68a3520c26b] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant (#358112)
git bisect good 2c981cb787c10ec7d9f2781b247fe68a3520c26b
# good: [3dfebe2d261500fe72da4c85d331e7463422c7b2] limo: 1.0.9 -> 1.0.10 (#367101)
git bisect good 3dfebe2d261500fe72da4c85d331e7463422c7b2
# good: [c8fcff4a74a9f2e04ab18b9ef41438bf952ff449] qgis-ltr: 3.34.13 -> 3.34.14 (#366816)
git bisect good c8fcff4a74a9f2e04ab18b9ef41438bf952ff449
# good: [d510f60a4de5c252c5fd28937ae79480681b66e6] lib.generators.toPlist: escape XML syntax in strings & keys (#356502)
git bisect good d510f60a4de5c252c5fd28937ae79480681b66e6
# good: [5cd24446689040fae20a2660b93e0a0984bf9029] nixosModules.MooseFS: Format (#367327)
git bisect good 5cd24446689040fae20a2660b93e0a0984bf9029
# good: [585f76290ed66a3fdc5aae0933b73f9fd3dca7e3] zenoh: disable all tests (#367608)
git bisect good 585f76290ed66a3fdc5aae0933b73f9fd3dca7e3
# first bad commit: [fc9c33366b98237cc759cdd90ef6058f5a1cb9dd] staging-next 2024-12-04 (#361878)
```
Even though I started a second pass, that will take forever now, due to constant bootstrapping…

Posting the initial pass' bisection log here, just in case someone with more compute to spare can finish the second pass before me.

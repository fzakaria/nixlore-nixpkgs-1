From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-desktop: 1.0.6 -> 1.5.1 / fix update-script
Date: Tue, 03 Dec 2024 20:33:11 +0000
Message-ID: <356737.c2515495728@nixpkgs.nixlore.dev>
In-Reply-To: <356737@nixpkgs.nixlore.dev>
References: <356737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356737#issuecomment-2515495728
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated to latest release, rebased due to treewide change on master, dropped darwin-support in derivation temporary until readded (please also add the update-script for darwin if you do so)

Hello, I tried launching the last version but it fails on my side:
```
21:30:31.194 (settings) › Some default values were missing, saving settings.
21:30:31.195 (settings) › Some default values were missing, saving settings.
21:30:31.195 (settings) › Some default values were missing, saving settings.

[ the same line repeated at least a hundred times ]

21:30:31.196 (main)     › uncaughtException RangeError: Maximum call stack size exceeded
    at o.processMessage (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:60062)
    at o.logData (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:59443)
    at r.<computed> [as info] (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:60871)
    at t.getSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:336969)
    at t.updateSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:336606)
    at t.getSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:337048)
    at t.updateSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:336606)
    at t.getSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:337048)
    at t.updateSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:336606)
    at t.getSettings (/nix/store/imab05ik1381d08mf5h4z81vqbfjj0hp-protonmail-desktop-1.5.1/share/proton-mail/app.asar/.webpack/main/index.js:7:337048) null
Unexpected error
Due to an error, the app will close. Try running it again and, if the problem persists, contact us. Information about the error can be found in the application log.
```
I am not sure what the problem could be, and I cannot exclude a problem on my side rather than yours. I will double-check tomorrow using my other laptop.

Edit: nevermind, it is working now on both my laptops. I probably had something wrong in my cache.

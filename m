From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Fix build on darwin
Date: Sun, 24 Nov 2024 03:32:55 +0000
Message-ID: <358601.c2495780813@nixpkgs.nixlore.dev>
In-Reply-To: <358601@nixpkgs.nixlore.dev>
References: <358601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358601#issuecomment-2495780813
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some weird thing happened.

https://hydra.nixos.org/job/nixpkgs/trunk/qt5.qtwebengine.aarch64-darwin

https://github.com/user-attachments/assets/adbfefa0-2650-4584-84ae-bbb86f3685c3

Grepping the logs of those 2 builds:

The green one:
```
Project MESSAGE: Using clang++ from /nix/store/3vhfsa0ysc545n970bf7jrjawp7yalcn-clang-wrapper-15.0.7/bin/clang++
clang version 15.0.7
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/g1iqk1kj8q36zqwrmchwic7dkxmj8mq6-clang-15.0.7/bin
```
The red one:
```
Project MESSAGE: Using clang++ from /nix/store/v39c0h6xv6hvki2k1bsyp5n090q8y2bp-clang-wrapper-16.0.6/bin/clang++
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/44hqr4414m3jldixkm4cq47q5pnpy83d-clang-16.0.6/bin
```
According to: https://github.com/NixOS/nixpkgs/blob/3917762ed3fe1a158ea4cbc329d51e5cfa1cced1/pkgs/development/libraries/qt-5/5.15/default.nix#L284-L298

Clang 15 should be used, commit https://github.com/NixOS/nixpkgs/commit/ab80059a1b36a2578471b5df16b6fc32ed95f4fb broke it? @reckenrode

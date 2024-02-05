From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 07:45:47 +0000
Message-ID: <285660.c1926394490@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926394490
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion.
I have an xp-pen pen tablet and when I tried this package, it did not start due to an error related to xcb on the Qt platform.
Also, it probably won't be able to load the config even if it successfully boots. This is because the app tries to read files under `/usr/lib/pentablet`.

NixOS already has [xp-pen-driver packages](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix) for certain products, which solve the `/usr/lib` problem and the libQt5 dependency problem.
This package is a generic driver as mentioned in #213263.
Therefore, I think it would be better to deal with packages by renaming and modifying existing packages.

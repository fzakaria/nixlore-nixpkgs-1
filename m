From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: arma3-unix-launcher
Date: Wed, 03 Jul 2024 19:56:14 +0000
Message-ID: <319732.c2207114181@nixpkgs.nixlore.dev>
In-Reply-To: <319732@nixpkgs.nixlore.dev>
References: <319732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319732#issuecomment-2207114181
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just include multiple licenses, though I'm not entirely sure what the Steamworks SDK license is, or if the license is in nixpkgs in the first place. I'd just mark it unfree if you don't know.

``` nix
meta = {
  description = "Arma 3 + DayZ SA Launcher";
  homepage = "https://github.com/muttleyxd/arma3-unix-launcher/";
  license = with lib.licenses; [
    # Launcher
    mit
    # Steamworks SDK
    unfree
  ];
  maintainers = with lib.maintainers; [ DrymarchonShaun ];
  mainProgram = "arma3-unix-launcher";
  platforms = with lib.platforms; linux ++ darwin;
};
```

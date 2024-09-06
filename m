From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-sh: init at 2.4.0
Date: Fri, 06 Sep 2024 15:27:18 +0000
Message-ID: <339289.c2334302997@nixpkgs.nixlore.dev>
In-Reply-To: <339289@nixpkgs.nixlore.dev>
References: <339289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339289#issuecomment-2334302997
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaekong When you create a PR here you target `master` by default (unless doing a backport), so if one of the dependencies does not build on `master`, I would expect the new package to not build as well.

`unstable` lags a bit behind `master` (a day or more if I'm not mistaken), but it is cut from it.
See this - https://nixos.wiki/wiki/Nix_channels - for more info about the channels.

To test your PR locally - and reproduce the failure - you can run (in the nixpkgs root dir):

`nix run "nixpkgs#nixpkgs-review" -- pr --print-result 339289`

I suggest waiting for a fix, but in the case of `swift`, it is going to take a bit of time.
Here's  a PR to keep an eye on:  #256956

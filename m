From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduwuit: fix x86_64-darwin
Date: Tue, 05 Nov 2024 22:20:23 +0000
Message-ID: <352911.c2458257431@nixpkgs.nixlore.dev>
In-Reply-To: <352911@nixpkgs.nixlore.dev>
References: <352911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352911#issuecomment-2458257431
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just curious is this something we should/can add to our [flake](https://github.com/girlbossceo/conduwuit/blob/main/nix/pkgs/main/default.nix#L138-L147)?

You may have to update your lockfile first (I'm not sure if your currently two-weeks old nixpkgs-unstable reference already contains the new SDK pattern), but yes, then you can also make use of the new macOS SDK pattern. Basically the new `apple-sdk` derivations replace the prior need to specify every macOS framework separately. There also was an older pattern for specifying a newer SDK than the default one, but the new one reads a lot nicer and is less error prone.

Conduwuit's flake will currently not build on x86_64-darwin for the same reason described in this PR (x86_64-darwin defaults to the 10.13 SDK, which does not include CommonCrypto).

Edit: I can test Mac builds and provide a potential PR towards conduwuit this weekend.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself from "code ownership" and 2.3 maintenance
Date: Mon, 27 May 2024 08:12:56 +0000
Message-ID: <314065.c2132905244@nixpkgs.nixlore.dev>
In-Reply-To: <314065@nixpkgs.nixlore.dev>
References: <314065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314065#issuecomment-2132905244
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not aware of this, but off the top of my head[1]:

* Keep Nix versions we've packaged up-to-date and apply security patches (and backport those!)
* Add new `nix_X_Y` attributes for new minors (and update `latest` attribute) and backport of appropriate
* Clean up unmaintained Nix minors.
* Keep `nixVersions.git` up-to-date[2] and backport.
* Decide which minor will be the next `nixVersions.stable`.
  * Special care must be exercised here given that 2.18 was kept for very good reasons so far. I recommend to have a few power-users (or be one yourself :p) to run a newer minor for a while for ~everything (means Hydra, home-manager etc) to see if there are notable regressions.

[1] feel free to document it somewhere, not having the time for this currently.
[2] This tracks Nix's master and is updated weekly. I usually run the `lib` tests against `nixVersions.git` as part of that procedure. Reasons are:
  * catch issues related to our packaging as early as possible
  * allow downstream users of Nix (e.g. home-manager, colmena or nix-darwin) to find issues on master with the way the use Nix without having to add another flake input just for that

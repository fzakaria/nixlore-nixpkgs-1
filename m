From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: `python3Packages.flaks-mail`
Date: Thu, 17 Oct 2024 22:18:49 +0000
Message-ID: <349350.c2420717708@nixpkgs.nixlore.dev>
In-Reply-To: <349350@nixpkgs.nixlore.dev>
References: <349350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349350#issuecomment-2420717708
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just a normal build failure of `pgadmin4` caused by `flask-mail`. The reason you're seeing different results between `nix build nixpkgs#pgadmin4` and `nixos-rebuild` is most likely that the version of nixpkgs differs between the two (the issue only arises on newer Python versions).

I've opened #349408 to disable the tests.

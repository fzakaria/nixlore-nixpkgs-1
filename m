From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Fri, 01 Dec 2023 10:58:55 +0000
Message-ID: <269358.r1759525966@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#pullrequestreview-1759525966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for calling me for a review. I would like to be very involved in the addition of this package, but I see various issues. I also wonder how come many dependecies I noticed needed when I first wanted to add these packages in https://github.com/NixOS/nixpkgs/pull/195144 weren't required. In anycase, I barely have time nowadays :cry: , so I'm afraid it will take me time to approve this after the next iteration.

Here are some general comments I have:

What would be the purpose of adding the `linien-server` package? It can run only on a RedPitaya OS - `armv7l-linux`, and Nix, nor NixOS don't support that yet. Not only that, it doesn't support running `linien-server` as a systemd service. I talked with upstream about this issues in numerous threads in their bug tracker. I will also note that I managed to add a `flake.nix` to linien's repo, and to cross compile it to armv7l, and I even managed to patch it to support a systemd based setup - that's all mentioned in these issues:

https://github.com/linien-org/linien/issues?q=is%3Aissue+is%3Aopen+involves%3Adoronbehar

Due to all of that, I'd remove linien-server from this PR in the meantime.

Additionally, the v1.0.0 update is supposed to be important. Please make sure that at least `linien-gui` v1.0.0 works with a real redpitaya running a linien-server v1.0.0.

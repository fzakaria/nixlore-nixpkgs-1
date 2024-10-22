From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 22 Oct 2024 01:36:10 +0000
Message-ID: <325037.r2383542016@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#pullrequestreview-2383542016
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get that this is well intended and all, but I simply do not understand the benefit here.

All of a sudden, you have no longer access to the systemd service's configuration at eval time and need to merge the unit file shipped with the package and the overrides made in `.nix` by hand.

Or, alternatively, deploy it blindly and then check whatever `systemctl cat` and `systemctl show` make of it.

Not to mention in case `cfg.package` is a custom derivation, it suddenly also needs to provide the same unit file as upstream.

In my mind, this is a huge decline of usability and increase of overhead.

And finally, I don't believe every single maintainer and drive-by merger checks the whole upstream diff of a version bump for changes in the unit file and then also understands the implications of it - meaning there is genuine risk of regressions by some unassuming upstream unit file change.

Take for example literally this PR.
It first worsened the sandboxing and then had an `EnvironmentFile=` regression.
The latter is something we likely only noticed by luck, as the VM tests don't cover a lot of variety.

From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Mon, 28 Apr 2025 18:01:33 +0000
Message-ID: <399775.c2836057431@nixpkgs.nixlore.dev>
In-Reply-To: <399775@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#issuecomment-2836057431
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find a public non-crates-io registry

The one I used to test an issue a while back was: https://crates.polomack.eu/ (https://github.com/Hirevo/alexandrie-index)

> should crates from different registries be placed into different directories?

Crane does this for some reason, but `cargo vendor` does not.

> considering the complexity of this, should we re-add a way that uses the cargo vendor command

I've seen a lot of pushback from nixpkgs maintainers to using upstream package managers to fetch dependencies (see yarn, pnpm, etc.). Unless there are some upstream stability guarantees for `cargo vendor`, I think this would not be accepted.

> does cargo vendor even support other registries?

It does. I'm using it as a workaround right now (custom `cargoDeps` override).

> should we do something similar to importCargoLock instead?

I think that's a fine approach, however for private registries we would need to be able to set custom headers to authenticate. Maybe something similar to the `netrcPhase` of `pkgs.fetchurl` where you can configure `curlOpts="-H <auth-header>"`? Obviously since we're not using curl this would be very different.

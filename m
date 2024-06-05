From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 12:01:27 +0000
Message-ID: <316934.c2149659793@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2149659793
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I agree that we shouldn't deviate too much from upstream, but we could alternatively move those defaults to something like [profiles/hardened.nix](https://github.com/NixOS/nixpkgs/blob/c5b6c986b3c071de25a192be7989e1fbb9e9fef9/nixos/modules/profiles/hardened.nix) or even a dedicated module for people to opt-in.

In this PR I've moved NixOS's current defaults to the hardened profile, but I'm not 100% on whether it's the best place, on the basis that:
* maintaining hardened.nix has maintenance costs (so all we've really done is distributed those costs, not reduced)
* keeping the overridden defaults in `hardened.nix` does still offer improved ergonomics for those that want to opt-out of those overrides, but not for `hardened.nix` users (who have to do the un-ergonomic "Ciphers = lib.mkForce [ ... ]".

Alternatives are to have an option `enableMozillaRecommendations` (or whoever we're trusting, and I'd like us to select *one* guide, if any).

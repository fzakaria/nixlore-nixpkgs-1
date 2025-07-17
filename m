From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove usage of emulator for shell completions
Date: Thu, 17 Jul 2025 21:47:52 +0000
Message-ID: <422712.c3085627739@nixpkgs.nixlore.dev>
In-Reply-To: <422712@nixpkgs.nixlore.dev>
References: <422712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422712#issuecomment-3085627739
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally you get what you get with overrideAttrs — virtually any override is dependent on implementation details of the package that are liable to change. Nixpkgs changes are liable to require adjustment of overrides at any time. In this case, you can get what you want by using an overlay, or by additionally overriding the buildPackages passed to the package.

yes, this is a problem which could be worked around on my side. i'd still consider it a regression. like if a nix package had an `installPhase` which didn't `callHook preInstall` and that disrupted a user's override, i'd fix that by adding the `callHook` in nixpkgs. i wouldn't be so dismissive as to say that nixpkgs owes _no_ consistency to downstream users.

i won't block this change, as i don't have any sense of how many non-emulator users there are v.s. override users, but i would hope solutions which don't disrupt the latter are at least considered before moving ahead with this. like only copy the build package completions if the emulator _isn't_ available.

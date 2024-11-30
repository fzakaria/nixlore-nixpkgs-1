From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: dontConfigure (by default)
Date: Sat, 30 Nov 2024 20:32:30 +0000
Message-ID: <360540.r2471071954@nixpkgs.nixlore.dev>
In-Reply-To: <360540@nixpkgs.nixlore.dev>
References: <360540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360540#pullrequestreview-2471071954
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am of course in favor of this because it makes way more sense for 100% of my own use cases. This is also very much in line with how `cargo fetch` works (ignoring the target architecture, feature-gated dependencies, etc. and downloading all possible dependency permutations even if they may or may not all get used in an actual build with specific configure time options).

I would be surprised to hear of any cases where this *breaks* a build—but is there any way to test that other than rebuilding everything that uses fetchCargoTarball and doesn't already manually specify this?

Reviewed-by: alerque <alerque@users.noreply.github.com>

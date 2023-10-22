From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Sun, 22 Oct 2023 18:54:26 +0000
Message-ID: <262721.c1774171070@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1774171070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This prevents you from executing hostPlatform binaries on the buildPlatform, even when build==host. It eliminates the epidemic of "works on native builds, breaks on cross-compiles".

> Otherwise we're going to keep playing whack-a-mole because 95% of nixpkgs developers don't test on cross, and Hydra and OfBorg have almost no coverage for cross. So we end up using humans as CI, which is not sustainable.


Enabling `strictDeps` would get us most of the way there.

Using (and improving) https://github.com/Artturin/diffing makes it easier to enable `strictDeps` per package

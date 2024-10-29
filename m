From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Tue, 29 Oct 2024 18:09:47 +0000
Message-ID: <351919.c2445003652@nixpkgs.nixlore.dev>
In-Reply-To: <351919@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#issuecomment-2445003652
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the `nixpkgs:trunk` jobset would grow to approximately 1.09× its current size after this change. Again, though, that’s not the same as if we were adding an equivalent number of totally new packages; the output compression bottleneck would not get meaningfully worse, since the majority of new jobs will already be getting built, but there would presumably be a cost in terms of queue scheduling. I consider the current state of affairs basically incoherent, so I think we should do this, but I do want some feedback from people with more sense of how Hydra will feel about it than me and perhaps some rough build numbers.

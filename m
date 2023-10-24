From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchmetrics: 1.1.2 -> 1.2.0
Date: Tue, 24 Oct 2023 13:49:40 +0000
Message-ID: <262759.c1777247798@nixpkgs.nixlore.dev>
In-Reply-To: <262759@nixpkgs.nixlore.dev>
References: <262759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262759#issuecomment-1777247798
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging because this fixes the build of `torchmetrics`.

`passthru.tests` is broken due to duplicate packages in the closure: I suspect this is because `pytorch-lightning` depends on `torchmetrics` and is provided the exposed copy of `torchmetrics`, not the one from `passthru.tests` with `doCheck = true`. I think that's what results in there being two copies of `torchmetrics` in the closure when try to test. I believe that should be handled in a followup PR.

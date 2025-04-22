From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: fix the eval on `linux`
Date: Tue, 22 Apr 2025 21:24:20 +0000
Message-ID: <400739.c2822516535@nixpkgs.nixlore.dev>
In-Reply-To: <400739@nixpkgs.nixlore.dev>
References: <400739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400739#issuecomment-2822516535
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, makes sense. Is the worry that this will break Hydra or some other automated tooling that can’t catch the error? It seems impractical to ensure that attributes of a derivation can reliably be evaluated on unsupported `meta.platforms`, and it causes enough headaches when it does break channel eval that I’d rather move in the direction of expecting it to work less rather than more. But if this is actually going to break something that isn’t easily fixable then of course we should merge this to fix it.

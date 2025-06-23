From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Mon, 23 Jun 2025 14:56:58 +0000
Message-ID: <415566.c2996824354@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-2996824354
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I’m not sure how we should move forward with this. I’d like to get a preliminary announcement out with a range we feel pretty confident that the drop will be within. I’d be happy to revert this back to 26.11 to 28.11 if you think there’s a chance there’ll be the maintenance resources past 27.11. Going as far as 29.11 seems excessive since it seems extremely unlikely we’d want to keep maintaining it past the end of security support. 26.11 is the first release coinciding with the latest macOS dropping support and is the earliest possible release there could be things (e.g. source releases or other packages requiring the latest SDK if it drops `x86_64-darwin` support, changes in Swift/LLVM/… making `x86_64-darwin` harder to keep running) making us assess the trade‐off between the benefit of continuing support (given usage statistics and so on) and the cost of the resources it’ll take (e.g. bottlenecking `staging-next` cycles in Hydra, taking limited maintainer time when the latest OS can’t run on the platform, cache size growth). So I personally feel we should say 26.11 to 27.11 or 28.11 as the range where we expect some release will drop full support for `x86_64-darwin`, but I’m not sure if you agree or not.

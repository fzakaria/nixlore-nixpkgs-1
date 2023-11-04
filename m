From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 12:24:21 +0000
Message-ID: <265358.c1793429339@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1793429339
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good. You can also add to the description something like "it currently relies on the security wrappers infrastructure, which [list caveats here], you could instead configure `rtprio` using `security.pam.loginLimits` without having to worry about those caveats" maybe with an example. Well, I don't care much, looks good.

Ok, created a PR that reimplements this option in terms of `security.pam.loginLimits`, because it seems this is better solution anyway: breaks no programs and it is also compatible with Home-Manager. Add in the description the caveats.

I am fine merging any of those 2 PRs, but I think if we want to just document every possible breakage out there, it is better to just put the solution that is less painful for users. WDYT @Artturin?

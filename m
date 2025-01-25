From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Sat, 25 Jan 2025 16:35:50 +0000
Message-ID: <374694.c2614023819@nixpkgs.nixlore.dev>
In-Reply-To: <374694@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#issuecomment-2614023819
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, this FEX issue regarding dynamically linked libraries was brought to my attention recently: https://github.com/FEX-Emu/FEX/issues/4301

> At the end of the day we should only dynamically link against PT_INTERP, libc, libgcc_s, libm, and libstdc++.

The FEX people are still looking into this, so it's hard to say what we should do exactly. I was told on their Discord that:

> FWIW the worst that'll happen right now is that you won't be able to safely enable library forwarding for certain 32-bit apps (those apps would crash if you enabled it)

**So for now I would say that this PR can go ahead**, we are not using thunking yet so this should not affect us, but we should look into it more when we consider bringing up any 32-bit thunk libs.

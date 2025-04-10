From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad: fix xmonad --recompile when cross-compiled
Date: Thu, 10 Apr 2025 18:37:27 +0000
Message-ID: <397767.c2794803853@nixpkgs.nixlore.dev>
In-Reply-To: <397767@nixpkgs.nixlore.dev>
References: <397767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397767#issuecomment-2794803853
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is, I guess, less wrong than before, but still incorrect. The cross compiler that would end up being used can't be executed on the platform that xmonad would run on. Therefore `xmonad --recompile` would fail due to an exec format error.

In principle, you'd need to pick out a cross compiled ghc, however, this is only possible for GHC < 9.6 at the moment…

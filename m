From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell `shellFor`: native libraries are no longer found
Date: Sat, 17 Aug 2024 20:37:56 +0000
Message-ID: <335387.c2294979430@nixpkgs.nixlore.dev>
In-Reply-To: <335387@nixpkgs.nixlore.dev>
References: <335387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335387#issuecomment-2294979430
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Especially since we decided against using runCommandNoCC but somehow arrived at similar behavior.

Sorry we broke this.

I wonder what the best fix is. Should shellFor just always add the GCC dep? Or should gcc maybe become a runtime dependency of cabal-install since apparently that's actually what's going on here?

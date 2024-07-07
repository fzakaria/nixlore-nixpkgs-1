From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: GHC ABIs don't match!
Date: Sun, 07 Jul 2024 09:56:46 +0000
Message-ID: <321569.c2212392391@nixpkgs.nixlore.dev>
In-Reply-To: <321569@nixpkgs.nixlore.dev>
References: <321569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321569#issuecomment-2212392391
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have figured out two fixes for your problem:

- [ ] I think the override for cabal-install which introduces the additional Cabal version is not neccessary, so I will try to drop this.
- [ ] I don’t think Cabal is relevant to the ABI match that HLS requires, so I will try to reduce the list of packages which we check for to not include Cabal.

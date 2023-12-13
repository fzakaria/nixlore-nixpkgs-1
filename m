From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Wed, 13 Dec 2023 15:46:52 +0000
Message-ID: <273238.c1854178634@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#issuecomment-1854178634
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thus far I pretty much followed the cabal.project to get it compiling.

I now went over the custom dependencies and forks:
- for http2 the pinning to a commit wasn't actually required (it was just pinned to version 4.2.2)
- With respect to vendoring, is this acceptable, as these are already available from nixpkgs:
  ```nix
  attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
  http2 = self.http2_4_2_2;
  aeson-pretty = super.aeson-pretty_0_8_10; 
  ```
- hs-socks can likely be updated on hackage, as Vincent Hanquez has stopped maintaining it, somebody (e.g I) can maybe overtake it
- direct-sqlcipher, sqlcipher-simple and aeson have orignal work in them and are maintained, so whether that work is accepted is unknown

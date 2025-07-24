From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Thu, 24 Jul 2025 10:56:33 +0000
Message-ID: <275304.c3113011602@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-3113011602
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12306 and https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12479 (included in GHC-9.12), our story for using TH in stage1 is much better. 

So I think it should be possible to turn on the internal-interpreter flag all the time: https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12400/diffs
I parked this MR since there wasn't much reason to pursue it at the time, but this sounds like a good reason.

And then we wouldn't need to do this dance around pretending that we are properly cross.

From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oama: init at 0.14
Date: Thu, 27 Jun 2024 07:02:50 +0000
Message-ID: <319267.c2193947317@nixpkgs.nixlore.dev>
In-Reply-To: <319267@nixpkgs.nixlore.dev>
References: <319267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319267#issuecomment-2193947317
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add a redirect. Just using `http2_3_0_3` and `warp_3_3_30` caused `warp` build to fail with:
```
Configuring warp-3.3.30...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
http2 >=3.0 && <5
```
Found the solution on [discord](https://discourse.nixos.org/t/haskell-project-with-private-dependency-that-should-come-from-another-haskellpackage-causes-encountered-missing-or-private-dependencies/26742/2).

Also bumped the version as I just saw a new release from yesterday :)

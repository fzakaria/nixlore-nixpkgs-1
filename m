From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hspec-discover-2.7.10
Date: Wed, 18 Sep 2024 03:38:38 +0000
Message-ID: <340320.c2357428290@nixpkgs.nixlore.dev>
In-Reply-To: <340320@nixpkgs.nixlore.dev>
References: <340320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340320#issuecomment-2357428290
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the getMonotonicTime is a ghcjs problem. It doesn't exist on 8.10 on either our fork or upstream.

On ghc HEAD (or 9.10) this should work https://gitlab.haskell.org/ghc/ghc/-/blob/master/libraries/ghc-internal/src/GHC/Internal/Clock.hsc?ref_type=heads#L40
```
#if defined(javascript_HOST_ARCH)
getMonotonicTimeNSec :: IO Word64
getMonotonicTimeNSec = do
  w <- getMonotonicTimeMSec
  return (floor w * 1000000)

foreign import javascript unsafe "performance.now" getMonotonicTimeMSec:: IO Double
```

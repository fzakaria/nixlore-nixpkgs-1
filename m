From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: Add signature verification
Date: Thu, 12 Jun 2025 14:32:51 +0000
Message-ID: <415905.c2967084275@nixpkgs.nixlore.dev>
In-Reply-To: <415905@nixpkgs.nixlore.dev>
References: <415905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415905#issuecomment-2967084275
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this method, verification always happens automatically because the verification process must complete successfully in order for the package to build.

My understanding is that if you use `postFetch` then when sources are added directly to the nix-store, say via `nix-prefetch-url` but there are other ways, the verification step is effectively bypassed.   So, no this method does not ensure that "verification always happens".

Remember in Nix source files are part of the content-addressable store and no guarantees are made about how those files came to be within that store; they are not build artefacts.

The approach I have contemplated in the past is to, as part of the Bitcoin build process, verify the provided hash of `src` matches the correct one `SHA256SUMS` and that that file is signed.  In the case of Bitcoin Core, you will also have to decide whose signature or signatures you are going to choose to require.

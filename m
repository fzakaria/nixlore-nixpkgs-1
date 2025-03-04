From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Tue, 04 Mar 2025 16:10:45 +0000
Message-ID: <385341.c2698188979@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#issuecomment-2698188979
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have seen more agregious code duplication when it comes to packaging electron apps, e.g. the NIX_OZONE env var or whatever it is called. That, IMO, is much worse than this duplication.
We could probably include that logic in the electron wrappper scripts. But I digress.

I also think it is the right move to have an headers-unpacked variable.

Now, my opinion on the implementation:
I think it doesn't matter for the binary build if the packed headers depend on the unpacked headers or the other way around. So we could keep the fetchurl. And just unpack it in a helper derivation, like currently done in a few places.
For the source build, we should just save the unpacked stuff as the derivation output and do the tar-ing in a helper derivation.

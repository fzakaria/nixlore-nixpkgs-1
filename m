From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: Fix displaying of results
Date: Mon, 28 Apr 2025 15:40:33 +0000
Message-ID: <392876.c2835677182@nixpkgs.nixlore.dev>
In-Reply-To: <392876@nixpkgs.nixlore.dev>
References: <392876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392876#issuecomment-2835677182
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the original squirreldisk code comes with an embedded `pdu` binary and we should use that binary instead of the one from nixpkgs.

My understanding is that the packages in nixpkgs should be built from source when possible and replacing prepackaged binaries is the right call. This approach has its drawbacks, requiring more work from maintainers, but it also has some benefits: we can more easily adopt packages to nixpkgs requirements, we can update them without waiting for upstream in case of vulnerabilities and we can ship for platforms which are not prepackaged by upstream. This package can be currently used on `aarch64-linux` but with this PR merged it would be no longer the case since upstream does not provide binaries for this platform.

> Basically, the reason this package is what it is in the first place, is because I didn't know about `autoPatchelfHook` and how to fix pre-packaged binaries when I first submitted it.

`autoPatchelfHook` is generally meant for proprietary software that cannot be built from source. I don't think it should be used here.

One more thing: commits should follow the `package: info about things done` so in this case something like `squirreldisk: fix`.

From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 13:56:22 +0000
Message-ID: <288509.c1941577853@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941577853
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm glad we managed to find some compromise. Given that it's legacy support, I don't expect those constants to change.

Probably a better name for `environment.ldso32` would be `environment.ldso_legacy` or `environment.x86_64_fallback` given how environment-specific it is. But all of this is a bit of a puzzle.

> does it still make such a difference when other 32-bit libs are already being evaluated like...

It still saves 1.4% of GC in my non-scientific test. I'm also thinking of server scenarios where those options would not be enabled.

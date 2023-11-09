From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Thu, 09 Nov 2023 00:42:48 +0000
Message-ID: <266172.c1802985554@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1802985554
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can do that. Thank you for clarifying. I’ve been erring on the side of avoiding rebuilds if possible, but I can put the fix in `haskell-modules/generic-builder.nix` so no one’s code breaks since that is an understandably higher priority.

(I assume that pushing the fix to staging instead is undesirable because there would be a risk of end-user code breaking before the next staging makes it way to master.)

I’ve tried to avoid rebuilds on Linux with my change. It’s narrowly targeted at clang stdenvs and only those using libc++, which Linux does not use by default. Once I confirm Cachix builds, I’ll update this PR.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "Unwrap python scripts when building an environment"
Date: Thu, 11 Apr 2024 13:56:10 +0000
Message-ID: <302385.c2049752973@nixpkgs.nixlore.dev>
In-Reply-To: <302385@nixpkgs.nixlore.dev>
References: <302385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302385#issuecomment-2049752973
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pypy3 on nixos is itself a mess, as it makes some very specific assumptions about argv and python path env var at build time. I am honestly amazed it built at all before... That said: such a change as the here-reverted PR made might warrant revisiting *some* python applications that made questionable assumptions before. https://github.com/NixOS/nixpkgs/pull/297628 having broken pypy3 doesn't mean pypy3 had reasonable build logic even before it was blown to pieces. The installation logic is quite involved as it goes through multiple iterations of wrapping and compiling, it doesn't just build all at once.

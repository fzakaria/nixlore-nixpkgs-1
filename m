From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Wed, 12 Mar 2025 09:05:57 +0000
Message-ID: <385549.c2717153636@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2717153636
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think hydra defaults to just the system part ("x86_64-linux") deliberately to make packages work on as many systems as possible (sans issues with auto detection). There is a discussion somewhere on discourse.nixos.org on changing that to target one of the higher `x86-64-v*`: https://discourse.nixos.org/t/pre-rfc-gradual-transition-of-nixos-x86-64-baseline-to-x86-64-v3-with-an-intermediate-step-to-x86-64-v2/35924

Maybe we are just fine with changing the status quo?
It would still work for people with avx512 enabled hardware, just with less performance. If they want to recover the performance, they would have to flip that boolean or set their `hostPlatform` accordingly and recompile it on their system (which should be fine, it's not such a heavy build, especially on modern hardware).
Everybody else would get a working package right now.

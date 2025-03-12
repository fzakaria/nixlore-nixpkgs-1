From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Wed, 12 Mar 2025 13:15:19 +0000
Message-ID: <385549.c2717850420@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2717850420
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks for looking at this!

Personally, I think it's probably not worth having a special flag for supporting AVX-512; it's perfectly snappy even with "only" AVX-2 (and some _newer_ CPUs like the one for which I reported the issue have support for AVX-512 removed again compared to older models), so my (weak) preference would be to never build with AVX-512.

I don't think there's a general policy for which CPUs nixpkgs supports, but I think it would be fine to set x86_64-v3 here until someone complains that it doesn't run on their CPU (and then consider lowering it further).

Additionally, if we have a flag I don't think it should reference AVX-512 specifically when it's actually setting the architecture level in a broader sense. If we really need this to be overridable, I'd suggest allowing passing in the string instead, or users can use `overrideAttrs` to replace the cmake build flag themselves.

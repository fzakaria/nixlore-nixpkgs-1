From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unbound: support DNS over QUIC (RFC 9250)
Date: Thu, 19 Jun 2025 14:43:35 +0000
Message-ID: <417917.c2988368957@nixpkgs.nixlore.dev>
In-Reply-To: <417917@nixpkgs.nixlore.dev>
References: <417917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417917#issuecomment-2988368957
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something removes the file `doc/unbound.rst.in`, which is why the patch fails. i'm trying to use the argument `excludes = ["doc/"];` for `fetchpatch` in order to make it ignore patching the documentation too for now since nothing relevant to this feature was updated. `fetchpatch` however ignores this parameter unless i change the hash too, as described here: https://nixos.org/manual/nixpkgs/stable/#fetchpatch

when i omit the hash to recompute it, it just returns the original hash to me, leaving me a bit confused on how to properly tell `fetchpatch` to apply this flag @LordGrimmauld

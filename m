From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpn.fetchDeps: fetchDeps not rebuilding when packages updated for workspace package
Date: Wed, 09 Apr 2025 19:38:00 +0000
Message-ID: <397412.c2790810820@nixpkgs.nixlore.dev>
In-Reply-To: <397412@nixpkgs.nixlore.dev>
References: <397412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397412#issuecomment-2790810820
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not think of building the pnpm deps as their own target, thank you!

A better error message would be very helpful: we mostly want to be able to effectively point people to the right solution when they encounter the error in local builds or in CI, so including the new hash is not necessary, since they'll be able to get it locally regardless.

> Unfortunately the pnpm-lock.yaml file is not in pnpmDeps

Ah I did not know this, and it's a bit unexpected to me. I'd assume the lockfile to be a dependency of the deps derivation and for the latter to rebuild if the former changes. Is it not included in full since it might only be a subset of its values that actually are relevant for a given deps derivation?

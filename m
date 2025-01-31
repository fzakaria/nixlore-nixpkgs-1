From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Fri, 31 Jan 2025 16:31:23 +0000
Message-ID: <370750.c2627757412@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2627757412
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker

> any idea if that's to be expected?

I'm not sure whether it is expected (even upstream info seems conflicted on this). It changed on Darwin some time last year, I think from #244633, but I have not verified this. Relevant upstream PR that forced `.so` for `p11-kit-client` (but not `p11-kit-trust`) is <https://github.com/p11-glue/p11-kit/pull/496> and <https://github.com/p11-glue/p11-kit/issues/612> may be relevant too for p11-kit-trust

Either way, though, it is a behavior upstream seems to be keeping for meson-built p11-kit so we probably should fix the nixpkgs `nss` derivation to use `stdenv.hostPlatform.extensions.sharedLibrary` for `p11-kit-trust`:

<https://github.com/NixOS/nixpkgs/blob/b55c7a9914e9b5b15d84ab0348932521a0f90184/pkgs/development/libraries/nss/generic.nix#L176-L179>

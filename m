From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Sat, 20 Apr 2024 19:34:36 +0000
Message-ID: <305391.c2067763629@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2067763629
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to checkout the `curl-8_7_1` tag upstream, apply the same patches as proposed here, and build successfully. I manually pointed the `PKG_CONFIG_PATH` to the nix store path from building rustls-ffi from this branch when running `configure --with-rustls`. That gives me at least a little bit of confidence that the upstream detection code is working with the patches applied (I think the Gentoo folks confirmed it too). I'm still not sure what's breaking in the passthrough test curl build. My understanding is the `pkg-config` hook in `curl` would be doing that `PKG_CONFIG_PATH` work for us.

I don't think it's load-bearing, but reading ["Writing packages providing pkg-config modules "](https://nixos.org/manual/nixpkgs/stable/#pkg-config-writing-packages) in the manual I noticed there's a `meta.pkgConfigModules = [ "rustls" ];` element for describing exported pkg config libs that should probably be included in the rustls-ffi derivation now.

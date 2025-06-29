From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 29 Jun 2025 20:21:55 +0000
Message-ID: <365057.r2969425249@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#pullrequestreview-2969425249
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks like a good basis for migrating checks and then the bootstrap. A few details left but I think we can land this soon.

There is one design point I am still unsure about, which is the stringly‐typed nature of the API. Using the `cxx` vs. `c++` ambiguity as an example, a check like `stdenv.hostPlatform.cxxlib == "libc++"` would be silently wrong right now. That might just be part of the Nix experience, but it is possible we could do better and make this less error‐prone – e.g. expose something `stdenv.hostPlatform.cxxlib == lib.toolchain.cxxlib.libcxx` to compare against, or `lib.toolchain.isLibcxx stdenv.hostPlatform`.

Maybe the existing `lib.systems.inspect` functionality offers everything we need here and we can just define patterns? But I think we should figure out what we want these checks to look like before migrating them across the tree. @alyssais Do you have any opinions on this?

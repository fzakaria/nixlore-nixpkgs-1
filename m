From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: freebsd13 -> freebsd
Date: Tue, 30 Apr 2024 16:02:16 +0000
Message-ID: <308032.c2085780915@nixpkgs.nixlore.dev>
In-Reply-To: <308032@nixpkgs.nixlore.dev>
References: <308032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308032#issuecomment-2085780915
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some references in favor of dropping the version number

https://wiki.freebsd.org/BinaryCompatibility
https://wiki.freebsd.org/KernelModulePackages (just the first paragraph)
https://wiki.freebsd.org/AddingSyscalls (edited to add this; this actually discusses some limited applications where forward compat is policy)
https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1984834380

tl;dr FreeBSD provides syscall abi backwards compatibility. We can convert that to forwards compatibility by running our buildbots on the oldest supported (wrt nixpkgs) version of FreeBSD. This can be further converted to forwards compatibility for _everyone_ once the [jail code](https://github.com/NixOS/nix/pull/9968) is merged, nix can simply be configured to build in a jail claiming to be the lowest supported version.

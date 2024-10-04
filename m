From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Fri, 04 Oct 2024 02:01:55 +0000
Message-ID: <325318.c2392647048@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2392647048
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl` depends on `openssl`. fetchers depend on `curl`. So basically everything in nixpkgs has a build-time dependency on `openssl`.

I would assume `ibm-sw-tmp2` is a dependency of `openssl-quantum`, thus explaining why your system is trying to build it.

Furthermore, that overlay applies to the x86_64 packages, but also the i686 packages. However you're injecting an x86_64 package into it in both cases. When you throw a 64-bit openssl into a 32-bit build process, obviously things are going to go wrong.

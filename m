From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: enable tests
Date: Sat, 17 May 2025 17:34:29 +0000
Message-ID: <407315.r2848359672@nixpkgs.nixlore.dev>
In-Reply-To: <407315@nixpkgs.nixlore.dev>
References: <407315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407315#pullrequestreview-2848359672
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like a good idea.

Tested after cherry-picking [the sole commit](https://github.com/NixOS/nixpkgs/pull/407315/commits/45bbb3a53d37c0ff86ea191af066c272a2b5939a) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/e06158e58f3adee28b139e9c2bcfcc41f8625b46): `rsync` itself still seems to work (just tested remote-copying some files, but I don't expect any breakage from this simple change).

The build process skips many tests due to missing root privileges -- that's something we can't change.  But there is one test that says `devices (Rsync needs root/fakeroot for device tests)`; that test should be enabled by adding `fakeroot` to `nativeBuildInputs`.

Besides, I support and approve that change.

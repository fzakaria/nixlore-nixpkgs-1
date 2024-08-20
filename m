From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libmd
Date: Tue, 20 Aug 2024 03:37:52 +0000
Message-ID: <335730.c2297899514@nixpkgs.nixlore.dev>
In-Reply-To: <335730@nixpkgs.nixlore.dev>
References: <335730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335730#issuecomment-2297899514
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual problem is in the native `freebsd.libmd` on aarch64-linux, before doing any sort of cross builds.

Setting `BOOTSTRAPPING` fixes this since it disables using intrinsics. That's probably the right approach here, I'll submit a PR once I know there aren't any other similar issues to fix

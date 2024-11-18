From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages: add manpages to their respective packages
Date: Mon, 18 Nov 2024 10:09:26 +0000
Message-ID: <293124.c2482520728@nixpkgs.nixlore.dev>
In-Reply-To: <293124@nixpkgs.nixlore.dev>
References: <293124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293124#issuecomment-2482520728
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has really unfortunate effects on closure size across the tree because of `execline` being used as the NOP `emulator` since https://github.com/NixOS/nixpkgs/pull/324071, which leads to workarounds like https://github.com/NixOS/nixpkgs/pull/351768 to avoid what would otherwise be an extremely small package. I opened https://github.com/NixOS/nixpkgs/pull/352682 as a workaround but maybe we should consider just reverting this or adopting another approach, given that these are still independent packages with different versions, per https://github.com/NixOS/nixpkgs/pull/352682#issuecomment-2452088450?

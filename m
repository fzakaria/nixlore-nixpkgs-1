From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: disable tests on FreeBSD
Date: Sun, 21 Jul 2024 04:23:58 +0000
Message-ID: <328776.c2241458720@nixpkgs.nixlore.dev>
In-Reply-To: <328776@nixpkgs.nixlore.dev>
References: <328776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328776#issuecomment-2241458720
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This final fallback was _not_ present when the nixpkgs patch was made to cpython originally. I did some tests and determined that the function being patched out is in fact never called during cpython 3.12 startup, even on importing uuid as mentioned in the code, so I'm going to pivot to try to remove that patch entirely from the cpython derivation.

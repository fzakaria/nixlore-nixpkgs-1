From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Thu, 10 Oct 2024 01:36:59 +0000
Message-ID: <342188.c2403723966@nixpkgs.nixlore.dev>
In-Reply-To: <342188@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#issuecomment-2403723966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be interesting to know why that is; which executable of SDL gets executed here.

My guess:

SDL has a `sdl-config`, its own `pkg-config`-like utility. This utility goes into its own `bin` output.
Because of this, packages linking to SDL usually needs SDL in buildInputs (libraries) and nativeBuildInputs too (the config utility).
Otherwise, errors like `sdl-config not found` happen.

On the other hand, Bochs uses `pkg-config` directly, so no problem here.

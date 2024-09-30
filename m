From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Mon, 30 Sep 2024 15:49:25 +0000
Message-ID: <345381.r2337965708@nixpkgs.nixlore.dev>
In-Reply-To: <345381@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#pullrequestreview-2337965708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm okay with dropping cdrtools if brasero can use another backend, but I don't think

> Downstream users are able to wrap brasero as providad by nixpkgs with both of these dependencies

is okay for simply removing libdvdcss support.

A lot of DVDs out there use it CSS, it's been known to work with brasero for a long time, and having this suddenly regress would be quite annoying.

I researched a bit, brasero support in rhythmbox seems to be only used to burn optical media, not read from it, and CSS isn't applicable to Audio CDs anyways.

So what do you think about replacing `brasero` with `brasero-original` in the `rhythmbox` derivation (which should really be called `brasero-unwrapped`)?

That should also prevent you from pulling in libdvdcss, without regressing it for people using brasero.

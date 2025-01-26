From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: SIGILL illegal instruction on aarch64-linux
Date: Sun, 26 Jan 2025 23:41:44 +0000
Message-ID: <375943.c2614637009@nixpkgs.nixlore.dev>
In-Reply-To: <375943@nixpkgs.nixlore.dev>
References: <375943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375943#issuecomment-2614637009
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great find! I'd spotted the lack of atomic operations on armv8 (as opposed to armv8.1) elsewhere being a problem but hadn't been able to track down where it was coming from, if it was even there.

I've tried modifying the derivation by passing `re2.dev` to `buildGoModule`'s `buildInputs` but I'm still getting the same error though... Could be entirely on me, this is my first time using `buildGoModule` so I'm not entirely clear on if `buildInputs` even propagate through that way?

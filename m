From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 12:17:21 +0000
Message-ID: <285660.c1926864746@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926864746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made something potentially horrible, but what I did is I have renamed `xppen` to `xppen-unwrapped` and instead of the `xppen` package it is now a `buildFHSEnv` wrapper. It does not yet allow writing configs (and I'm not sure I'll be able to achieve that, alas), but now it at least can find them (checked with `strace`) without creating any nixos modules. It achieves that by linking the `${xppen-unwrapped}/usr/lib/pentablet` directory from `xppen-unwrapped` into the FHS environment at `/var/lib/pentablet`

And I also applied your `sed` patch, nixpkgs doesn't allow modifying `/usr` in FHS environments, but `/var` is fortunately writable. If I understand that correctly it is because it creates all the necessary directories at runtime and at runtime `/var` is read-write mounted from the "host", but that's more of a guess, have not done much investigating in regards to this.

From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Tue, 28 May 2024 21:19:06 +0000
Message-ID: <314845.c2136129429@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2136129429
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like making a one-off `useMusl` static hack for just one package (I think we we should delete it, not use it). I also don't like using `pkgsStatic` and `pkgsCross` within Nixpkgs. I wonder what option I would like :)

Personally I find `pkgsStatic` much worse. It's easier to just override one thing (`libc`) than re-instantiate the entire nixpkgs and hope it evaluates to an equivalent compiler toolchain (and not drift over time). The only real alternative I see is to use `glibc.static`. But imo `useMusl` is already a decent improvement.

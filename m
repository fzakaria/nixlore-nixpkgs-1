From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Fri, 27 Oct 2023 15:58:28 +0000
Message-ID: <263446.c1783153696@nixpkgs.nixlore.dev>
In-Reply-To: <263446@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#issuecomment-1783153696
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe also xz in multi-threaded compression mode produces non-reproducible archives. This would preclude its use in nixpkgs but if a certain upstream is happy to do it then that's their decision.

@tpwrules `xz` compression is reproducible. Both in single- and multi-threaded mode -- at least from my testing. The two modes produce different outputs, as discussed before, but are reproducible on their own.

But even if `xz` compression wouldn't be reproducible, we are talking about decompression, not compression!

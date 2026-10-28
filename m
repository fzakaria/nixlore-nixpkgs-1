From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dxvk_2: 2.3 -> 2.3.1
Date: Wed, 28 Oct 2026 21:51:50 +0000
Message-ID: <302187.c6481577482@nixpkgs.nixlore.dev>
In-Reply-To: <302187@nixpkgs.nixlore.dev>
References: <302187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302187#issuecomment-6481577482
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode Do you know why we need to avoid mcf gthreads for this? I see the comments about things not starting, but I mean on more of a fundamental level, why that is happening in the first place.

See https://github.com/NixOS/nixpkgs/pull/302187#issuecomment-2080317194. The mcfgthread DLL has to be copied into the user’s Wine prefix, or it won’t work.

> I am asking because with GCC NG, it is unfortunately a bit more cumbersome to override specific package's threading models because of how `makeScopeWithSplicing` works. (An overlay to adjust the whole package set still works great, however.)

Can it be handled with separate stdenvs for the different threading models like LLVM does to support different C++ standard library implementations?

(Actually, will that be supported in GCC NG? In theory, libc++ should work with GCC ….)

But anyway, if it’s possible to force the theading model to Win32 somehow, I’d prefer to continue doing that (especially if it’s supportable via override).

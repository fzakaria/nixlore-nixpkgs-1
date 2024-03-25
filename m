From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: fix dependencies on Darwin/Clang16
Date: Mon, 25 Mar 2024 17:13:33 +0000
Message-ID: <298957.c2018502609@nixpkgs.nixlore.dev>
In-Reply-To: <298957@nixpkgs.nixlore.dev>
References: <298957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298957#issuecomment-2018502609
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for splitting the patches! Could you paste the output log of building sympow without the relaxed test?
In the other PR, the sympow configure output you pasted claims that the FPU supports double double precision (105 bits), but I find that highly unlikely. In a sense, Apple Silicon should be "easier" for sympow to support since it doesn't support extended precision (80-bit) floating point arithmetic, just the 64-bit doubles sympow requires.

Maybe this is an artifact of compiling the test program `fpubits` with `-O3`? The configure script claims it forces `-O3` to ensure fused multiply-adds are being emitted, but maybe Clang is being even cleverer since the resulting output is "too precise". You can try seeing if a patch like https://gitweb.gentoo.org/repo/gentoo.git/tree/sci-mathematics/sympow/files/sympow-2.023.6-dont-force-O3.patch helps.

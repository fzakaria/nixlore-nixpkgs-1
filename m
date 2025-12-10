From: "sdt16" <sdt16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bear fails with erro
Date: Wed, 10 Dec 2025 01:12:25 +0000
Message-ID: <275145.c3634939696@nixpkgs.nixlore.dev>
In-Reply-To: <275145@nixpkgs.nixlore.dev>
References: <275145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275145#issuecomment-3634939696
X-GitHub-Login: sdt16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like the issue may be more that bear is preloading libraries into the make process, which then try to reference newer versions of glibc than the system wide glibc (`/lib64/libc.so.6`) . I'd guess this is happening with non-nix compiled make/gcc/etc on non-NixOS boxes.

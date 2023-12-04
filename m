From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix posix_spawn use on Darwin, Hurd, and other platforms
Date: Mon, 04 Dec 2023 17:06:17 +0000
Message-ID: <272047.c1839090479@nixpkgs.nixlore.dev>
In-Reply-To: <272047@nixpkgs.nixlore.dev>
References: <272047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272047#issuecomment-1839090479
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are known to fail with `In procedure bytevector-u8-ref: Argument 2 out of range`. The fix is to set `dontStrip = stdenv.isDarwin` in some Guile dependencies. See termux/termux-packages#14806.

For example, for fixing `guile-lzma`, add the line to `scheme-bytestructures`.

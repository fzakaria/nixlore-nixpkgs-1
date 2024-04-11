From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Thu, 11 Apr 2024 05:41:02 +0000
Message-ID: <271473.c2048962201@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-2048962201
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `glibc` it might work today, but it will change eventually: https://sourceware.org/glibc/wiki/FAQ "In glibc 2.27, released in 2018, support for statically linked programs that call dlopen was deprecated. The intent was to simplify support for statically linked programs and avoid the problematic use cases that users created by mixing the two linkage models. Users should either link statically or dynamically, picking the model that best meets their needs while avoiding a hybrid mix of the two."

Static `musl` (which is what `pkgsStatic` on `nixpkgs` uses) would always fail at runtime on `dlopen()` calls: https://git.musl-libc.org/cgit/musl/tree/src/ldso/dlopen.c

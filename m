From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Sun, 31 Dec 2023 19:25:41 +0000
Message-ID: <269548.c1873021674@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1873021674
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run @abathur’s test on macOS 14, this is the output I get. What’s bringing in `/usr/lib/libc++.1.dylib`?

```
dyld[18325]: running initializer 0x18f596590 in /usr/lib/libSystem.B.dylib
dyld[18325]: running initializer 0x10305287c in /nix/store/q6xbm41j3x3sqbachbhxff5mlyn01280-libcxx-16.0.6/lib/libc++.1.0.dylib
dyld[18325]: running initializer 0x102c217c0 in /nix/store/9ybjk0l75sl9jgsgc8yx4s1pcqwnq2jv-libcxx-15.0.7/lib/libc++.1.0.dylib
dlopen /nix/store/9ybjk0l75sl9jgsgc8yx4s1pcqwnq2jv-libcxx-15.0.7/lib/libc++.dylib: succeeded
dyld[18325]: running initializer 0x10315e75c in /nix/store/zb8azf35inr8kwbysv0y960bpn090z4g-libcxx-16.0.6/lib/libc++.1.0.dylib
dlopen /nix/store/zb8azf35inr8kwbysv0y960bpn090z4g-libcxx-16.0.6/lib/libc++.dylib: succeeded
```

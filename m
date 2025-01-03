From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Fri, 03 Jan 2025 21:11:26 +0000
Message-ID: <366922.c2569823118@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2569823118
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now builds for me. Does the pkg-config file belong under bin?

```
greg@jude ~ @ ll result/bin/pkgconfig/
total 4
-r--r--r-- 2 root root 322 Dec 31  1969 zlib.pc
```

I believe that those still belong under `lib/`

```
@ find /nix/store -type d -name pkgconfig | grep mingw
/nix/store/0iyhgjknxxwr6nqw7xwqlzi79gngp2ic-zlib-x86_64-w64-mingw32-1.3.1-dev/lib/pkgconfig
/nix/store/5gc8pw7w7mkq5lqlfac0rqx6dymbvwm2-brotli-x86_64-w64-mingw32-1.1.0-dev/lib/pkgconfig
/nix/store/vnjkhgadl688a9liz286qs7z1rzyb68i-bzip2-x86_64-w64-mingw32-1.0.8-dev/lib/pkgconfig
/nix/store/xfygbm4qjc88dpx298c0ckxggzq1s04g-xz-x86_64-w64-mingw32-5.6.3-dev/lib/pkgconfig
/nix/store/gahg8vdv0m8kb7xqpiy3afwzrikwidfz-nghttp2-x86_64-w64-mingw32-1.64.0-dev/lib/pkgconfig
/nix/store/q88z2fqdryqpgcqyjj1damx26bqqi62s-pcre2-x86_64-w64-mingw32-10.44-dev/lib/pkgconfig
/nix/store/2f5s4pih0s0915cm5sv5ns4jmdvvqmzd-icu4c-x86_64-w64-mingw32-74.2-dev/lib/pkgconfig
/nix/store/qfnzx696najyi518119wxkgriv81qpfs-zstd-x86_64-w64-mingw32-1.5.6-dev/lib/pkgconfig
/nix/store/c94fja7dmkbvl1wisf8v08mfgjc4vmxl-libidn2-x86_64-w64-mingw32-2.3.7-dev/lib/pkgconfig
/nix/store/yc8mfw8kmqisclb5almdyg6ayh7dg15w-openssl-x86_64-w64-mingw32-3.3.2-dev/lib/pkgconfig
/nix/store/qds49amz4x9h92zcqgp68xnsiy8gzfiv-libssh2-x86_64-w64-mingw32-1.11.1-dev/lib/pkgconfig
/nix/store/lbljf9jbfbzdhmah067va6lk3a8ag0ma-curl-x86_64-w64-mingw32-8.11.0-dev/lib/pkgconfig
/nix/store/cmgc9kwhfdwbxbx97r5cggqnwdzn0vyn-sword-x86_64-w64-mingw32-1.9.0-dev/lib/pkgconfig
/nix/store/i08cmbkxf7z5zckyd9zzszfp77ycvndx-zlib-x86_64-w64-mingw32-1.3.1-dev/lib/pkgconfig
/nix/store/3p0l8cg0b749yjwwzrhg1wf1kv9l25pw-zlib-aarch64-w64-mingw32-1.3.1/bin/pkgconfig
```

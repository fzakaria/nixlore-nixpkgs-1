From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Sat, 29 Mar 2025 14:54:36 +0000
Message-ID: <393332.c2763424774@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2763424774
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled it for the actual godot test itself but completely forgot to for the following commands lmao my bad.

```bash
buymymojo@nixos /home/buymymojo > LD_DEBUG=files /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114/share/dotnet/dotnet --info 2>&1 | grep libicui18                                                                                                                                                                                     01:53
     67347:     file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0];  dynamically loaded by /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114/share/dotnet/shared/Microsoft.NETCore.App/8.0.14/libcoreclr.so [0]
     67347:     file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0];  generating link map
     67347:     calling init: /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76
     67347:     opening file=/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0]; direct_opencount=1
     67347:     calling fini: /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76 [0]
```

```bash
buymymojo@nixos /home/buymymojo > strace /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114/share/dotnet/dotnet --info 2>&1 | grep libicu                                                                                                                                                                                         0.328s 01:54
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.106", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.105", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.104", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.103", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.102", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.101", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.100", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.99", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.98", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.97", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.96", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.95", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.94", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.93", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.92", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.91", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.90", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.89", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.88", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.87", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.86", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.85", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.84", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.83", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.82", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.81", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.80", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.79", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.78", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.77", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.76", O_RDONLY|O_CLOEXEC) = 23
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/glibc-hwcaps/x86-64-v3/libicudata.so.76", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/glibc-hwcaps/x86-64-v2/libicudata.so.76", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicudata.so.76", O_RDONLY|O_CLOEXEC) = 23
openat(AT_FDCWD, "/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicui18n.so.76", O_RDONLY|O_CLOEXEC) = 23
```

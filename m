From: "attilaersek" <attilaersek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow using `buildDotnetModule` without pulling in ICU
Date: Mon, 08 Apr 2024 08:51:22 +0000
Message-ID: <301775.c2042208077@nixpkgs.nixlore.dev>
In-Reply-To: <301775@nixpkgs.nixlore.dev>
References: <301775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301775#issuecomment-2042208077
X-GitHub-Login: attilaersek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could also solve the problem of statically patching the dotnet binaries to an icu that was built with a specific glibc version. Since the glibc is bumped a few day ago the dotnet package is failing due to missing glibc version required by icu:
```
[stderr] Failed to load /nix/store/xn3pb7426w4kq7ii7zm229h6bivy0agz-dotnet-sdk-8.0.203/shared/Microsoft.NETCore.App/8.0.3/libcoreclr.so, error: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/qwnmd1a9zxfjqgkhv3jyyf86r9jm4gsq-icu4c-73.2/lib/libicui18n.so)
```

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.3.0 -> 0.3.1
Date: Thu, 22 Aug 2024 06:19:29 +0000
Message-ID: <330270.c2303871492@nixpkgs.nixlore.dev>
In-Reply-To: <330270@nixpkgs.nixlore.dev>
References: <330270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330270#issuecomment-2303871492
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's failing on aarch64-linux

Looking at ofborg failure https://github.com/NixOS/nixpkgs/pull/330270/checks?check_run_id=27988401525 it's a dependency failure, not `libcamera` itself:

```
error: 1 dependencies of derivation '/nix/store/65x5k834vifb27901h564hr0dnd6dj5c-libcamera-0.3.1.drv' failed to build
```

The real failure is a few lines above:

```
Summary of Failures:

14/14 test_opus_encode     TIMEOUT        240.12s   killed by signal 15 SIGTERM

Ok:                 13
Expected Fail:      0
Fail:               0
Unexpected Pass:    0
Skipped:            0
Timeout:            1

Full log written to /build/opus-1.5.2/build/meson-logs/testlog.txt
checking for link... yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking for strcasecmp... yes
error: builder for '/nix/store/r41aqa4w86r2qd3ny8fix949p6f5bg5a-libopus-1.5.2.drv' failed with exit code 1;
```

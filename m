From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on x86_64-darwin due to aws-sdk-cpp dependency
Date: Tue, 23 Jul 2024 15:11:13 +0000
Message-ID: <331356.c2261268118@nixpkgs.nixlore.dev>
In-Reply-To: <331356@nixpkgs.nixlore.dev>
References: <331356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331356#issuecomment-2261268118
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the log I see:

```
CMake Error at /nix/store/g5gbyqg07ghwf8hi0jdsm6762pj7yrcc-cmake-3.29.2/share/cmake-3.29/Modules/GoogleTestAddTests.cmake:112 (message):
  Error running test executable.

    Path: '/tmp/nix-build-aws-sdk-cpp-1.11.318.drv-0/source/build/tests/aws-cpp-sdk-s3-unit-tests/aws-cpp-sdk-s3-unit-tests'
    Working directory: '/tmp/nix-build-aws-sdk-cpp-1.11.318.drv-0/source/build/tests/aws-cpp-sdk-s3-unit-tests'
    Result: Process terminated due to timeout
    Output:
```

but the build only lasts ~6 minutes, so it's a bit surprising that it would time out (unless this is a timeout in _their_ tests and not the runner)

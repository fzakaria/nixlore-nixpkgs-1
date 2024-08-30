From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 00:16:09 +0000
Message-ID: <338281.c2319521669@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2319521669
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with the current latest commit (`72e7d53e8567d950e4d29fd1f2e94507e92b482e`) gets a bit further but has a different problem.
```shell
[nix-shell:~/workplace/nixpkgs]$ nix-build -A nesting
these 2 derivations will be built:
  /nix/store/n09msfjia44p0y3mrd5zy1vflb2nbs9b-nesting-0.2.2-dev-go-modules.drv
  /nix/store/v8w7w7acgbif2sda0w8bffdm0rxz697r-nesting-0.2.2-dev.drv
...
Running phase: buildPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
Building subPackage ./cmd/nesting
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from ./virtualization_11.h:9:
./virtualization_helper.h:25:9: warning: macOS 12.3 API has been disabled [-W#pragma-messages]
#pragma message("macOS 12.3 API has been disabled")
        ^
./virtualization_helper.h:32:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
#pragma message("macOS 13 API has been disabled")
        ^
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
./virtualization_11.h:10:9: fatal error: 'Virtualization/Virtualization.h' file not found
#import <Virtualization/Virtualization.h>
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 warnings and 1 error generated.
error: builder for '/nix/store/v8w7w7acgbif2sda0w8bffdm0rxz697r-nesting-0.2.2-dev.drv' failed with exit code 1;
       last 10 log lines:
       > #pragma message("macOS 12.3 API has been disabled")
       >         ^
       > ./virtualization_helper.h:32:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
       > #pragma message("macOS 13 API has been disabled")
       >         ^
       > In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
       > ./virtualization_11.h:10:9: fatal error: 'Virtualization/Virtualization.h' file not found
       > #import <Virtualization/Virtualization.h>
       >         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 2 warnings and 1 error generated.
       For full logs, run 'nix log /nix/store/v8w7w7acgbif2sda0w8bffdm0rxz697r-nesting-0.2.2-dev.drv'.
```
For reference, this is on an Apple MacBook Pro with an M2 Pro on macOS Sonoma 14.6.1.

It's likely because I'm missing Xcode as a build input.

https://github.com/Code-Hex/vz/tree/c3198942b1b797ac424b673e06769f45bef0d275?tab=readme-ov-file#known-compile-time-warnings

Probably need to follow one of the existing language and framework guides in the Nixpkgs manual:

* [Darwin](https://nixos.org/manual/nixpkgs/stable/#sec-darwin)
* [iOS](https://nixos.org/manual/nixpkgs/stable/#ios)

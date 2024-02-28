From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_7: 7.0.405 -> 7.0.406
Date: Wed, 28 Feb 2024 14:32:46 +0000
Message-ID: <292096.c1969115338@nixpkgs.nixlore.dev>
In-Reply-To: <292096@nixpkgs.nixlore.dev>
References: <292096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292096#issuecomment-1969115338
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a known issue with `icu` on master right now? Build is failing with:

```sh
error: builder for '/nix/store/dfzn0bwpll2lhalys3mhzhdqg0j6xbn7-dotnet-sdk-7.0.406.drv' failed with exit code 134;
       last 10 log lines:
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-dotnet-sdk-7.0.406.drv-0/ in /nix/store/gg3nx9fr6f13bqgs6m10y6lrndf4fa3q-dotnet-sdk-7.0.406...
       > patching script interpreter paths in /nix/store/gg3nx9fr6f13bqgs6m10y6lrndf4fa3q-dotnet-sdk-7.0.406
       > stripping (with command strip and flags -S) in  /nix/store/gg3nx9fr6f13bqgs6m10y6lrndf4fa3q-dotnet-sdk-7.0.406/bin
       > rewriting symlink /nix/store/gg3nx9fr6f13bqgs6m10y6lrndf4fa3q-dotnet-sdk-7.0.406/bin/dotnet to be relative to /nix/store/gg3nx9fr6f13bqgs6m10y6lrndf4fa3q-dotnet-sdk-7.0.406
       > Running phase: installCheckPhase
       > Could not load ICU data. UErrorCode: 2
       > /nix/store/zzgwc93q7ycxwks9743f0900i1lagc98-stdenv-darwin/setup: line 1587: 55745 Abort trap: 6           $out/bin/dotnet --info
       For full logs, run 'nix log /nix/store/dfzn0bwpll2lhalys3mhzhdqg0j6xbn7-dotnet-sdk-7.0.406.drv'.
error: 1 dependencies of derivation '/nix/store/4kd15phziph9zzj4srikz26hpd654r43-dotnet-build-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1c6z2aqnf5h0f2vq7hq4v3m12v028k49-dotnet-check-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dy23r4yi1d8p8vlh97q3ibcdwxwy44nk-dotnet-install-hook.drv' failed to build
```

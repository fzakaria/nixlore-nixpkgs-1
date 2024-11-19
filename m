From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix installCheck on aarch64-darwin
Date: Tue, 19 Nov 2024 11:10:07 +0000
Message-ID: <355853.c2485412975@nixpkgs.nixlore.dev>
In-Reply-To: <355853@nixpkgs.nixlore.dev>
References: <355853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355853#issuecomment-2485412975
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have the same problem building ghostscript but the provided fix allows building, but the resulting binary still fails.
```
 nix run "github:nixos/nixpkgs?ref=pull/355853/head#ghostscript" -- gs --help
dyld[46794]: Library not loaded: libgs.10.dylib
  Referenced from: <497CFDBA-A6D1-332C-B983-C3CFF6293055> /nix/store/i7wwb7hdnxhng7v356skk8qrzx2w4ds2-ghostscript-10.04.0/bin/gs
  Reason: tried: 'libgs.10.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibgs.10.dylib' (no such file), 'libgs.10.dylib' (no such file), '/usr/local/lib/libgs.10.dylib' (no such file), '/usr/lib/libgs.10.dylib' (no such file, not in dyld cache), '/Users/nolith/.config/nolith-nix/libgs.10.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/Users/nolith/.config/nolith-nix/libgs.10.dylib' (no such file), '/Users/nolith/.config/nolith-nix/libgs.10.dylib' (no such file), '/usr/local/lib/libgs.10.dylib' (no such file), '/usr/lib/libgs.10.dylib' (no such file, not in dyld cache)
[1]    46794 abort      nix run "github:nixos/nixpkgs?ref=pull/355853/head#ghostscript" -- gs --help
```
Am I doing something wrong?

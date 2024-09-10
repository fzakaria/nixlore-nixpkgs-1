From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Tue, 10 Sep 2024 08:47:11 +0000
Message-ID: <337961.c2340047874@nixpkgs.nixlore.dev>
In-Reply-To: <337961@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#issuecomment-2340047874
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil, I assume this is because of the `stdenv.overrides` inherited from the previous stage (and `stdenvOverrides` taking precedence over `allPackages`)?

https://github.com/NixOS/nixpkgs/blob/c2090cb3038be415e3977efaaa60d5e8b4411402/pkgs/stdenv/linux/default.nix#L667-L701
https://github.com/NixOS/nixpkgs/blob/c2090cb3038be415e3977efaaa60d5e8b4411402/pkgs/top-level/stage.nix#L161-L165
https://github.com/NixOS/nixpkgs/blob/c2090cb3038be415e3977efaaa60d5e8b4411402/pkgs/top-level/stage.nix#L352-L363

This feels really weird to me, especially since the inherited (g)libc depends on `xgcc-*-libgcc` while other packages (that are not present in `stdenv.overrides`) are using regular `gcc-*-libgcc`. E.g.
```console
$ nix path-info --recursive $(nix build --no-link --print-out-paths --file . bash^out) | fgrep libgcc
/nix/store/3kghvsns26scklmgi2f14787lzwrvqnf-xgcc-13.3.0-libgcc
```
```console
nix path-info --recursive $(nix build --no-link --print-out-paths --file . coreutils^out) | fgrep libgcc
/nix/store/3kghvsns26scklmgi2f14787lzwrvqnf-xgcc-13.3.0-libgcc
/nix/store/vxk9halw286r11jabdyni93kkghhb9f5-gcc-13.3.0-libgcc
```
But perhaps that is a separate issue.

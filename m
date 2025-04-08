From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 08 Apr 2025 11:06:39 +0000
Message-ID: <395169.c2786069337@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2786069337
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a little bit of digging here. There's no such issue with `libgccjit` in Homebrew, so I think that rules out a problem with gcc's own makefiles.

I guess the fault lies either with the stdenv on darwin or with how gcc is built, and this was not easy to make sense of when I looked, so perhaps we can take the liberty of pinging the three @NixOS/darwin-core members for an opinion on which it might be? 🙏

Summarising the issue for their convenience, our `libgccjit` dylib ends up with two duplicate RPATH entries, which was previously deprecated and now is blocked from loading on MacOS 15.4:

```
$ dyld_info /nix/store/lzxyfrbxm4vjxya4fxvibnw3pj4fqsfn-libgccjit-14-20241116/lib/libgccjit.0.dylib
/nix/store/lzxyfrbxm4vjxya4fxvibnw3pj4fqsfn-libgccjit-14-20241116/lib/libgccjit.0.dylib [arm64]:
   duplicate LC_RPATH '@loader_path'
```

```
# Two duplicated entries
$ otool -l /nix/store/lzxyfrbxm4vjxya4fxvibnw3pj4fqsfn-libgccjit-14-20241116/lib/libgccjit.0.dylib | awk '/ path (.*?) / { print $2 }'|sort|uniq -d
@loader_path
/nix/store/j2slpwgyy4w7zjjfyhhpsc7fkg1s19z3-libSystem-B/lib
```

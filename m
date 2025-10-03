From: "Haennetz" <Haennetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Fri, 03 Oct 2025 16:54:16 +0000
Message-ID: <415116.c3366448461@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3366448461
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the release to build a package for `invidious-companion` but when is tested it with NixOS I got the following error message
```
Could not start dynamically linked executable: /nix/store/4rp4b05p6665wa2426mxm9hkflqb3irw-invidious-companion-0.1/bin/invidious-companion
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
I tried then to use `autoPatchelfHook` but this also didn't work, I got the following error message
```
error: Could not find standalone binary section.
```
It looks like that `autoPatchelfHook` strips the binary section as well.

I didn't try the last option
> Wrap the program to run in an FHS-like environment using buildFHSEnv

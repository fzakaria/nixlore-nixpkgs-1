From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: spurious and repeated `--target` warnings when building packages with ghc on macOS
Date: Wed, 26 Mar 2025 18:57:06 +0000
Message-ID: <389038.c2755466374@nixpkgs.nixlore.dev>
In-Reply-To: <389038@nixpkgs.nixlore.dev>
References: <389038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389038#issuecomment-2755466374
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #379593 merged into `nixos-unstable` at aa1f3eb6fa1c7000d80a5c33828d3eaf69fa3bbf, I tried the reproducer again with 698214a32beb4f4c8e3942372c694f40848b360d checked out. Unfortunately, I still see the warning:

```
Warning: supplying the --target arm64-apple-darwin != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```

Technically, **`arm64`** ≠ **`aarch64`**, but in reality they're the same. Maybe #393213 will fix this?

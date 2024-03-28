From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 00:03:56 +0000
Message-ID: <299606.c2024175707@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2024175707
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode does this answer your question?
> 
> ```
> $ readlink -f $(type -p strip)
> /nix/store/j0w1bxkg0lyw39dwsh3zpqzac2l05dkp-binutils-wrapper-2.40/bin/strip
> ```

How did that get in the path? The `strip` in the Darwin stdenv is `llvm-strip`. The only way to get `strip` from GNU binutils is by adding the top-level binutils as a native build input, to `environment.systemPackages` in nix-darwin, `nix-env -i`, etc.

I agree this is an issue that should be solved because users could have some particular `strip` on their path, and it would be bad if that resulted in a broken binary. However, I’d also like to understand how GNU binutils is being used in nixpkgs on Darwin. There’s not really a good reason to use it, especially if `strip` still causes problems with Mach-O binaries.

(If Rust can’t be made to invoke an absolute-pathed `strip`, can `rustc` or `cargo` in nixpkgs be wrapped with a known-working `strip` first on its path?)

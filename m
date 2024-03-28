From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 11:43:11 +0000
Message-ID: <299606.c2024984361@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2024984361
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode 

> How did that get in the path? ... The only way to get strip from GNU binutils is by adding the top-level binutils as a native build input

Correct, because I have `binutils` in my `environment.systemPackages`. I'm a relatively recent (1-2 years?) convert from homebrew\*, and one of my first steps to ease the transition was just putting into `systemPackages` most anything I had installed system-wide with homebrew. I use tools like `nm`, `objdump`, and `strings` from time to time, and it's inconvenient to have to enter a nix shell for a quick one-off command (startup time, etc.), so I included binutils in the list of "things I always want installed." I assumed that using the nix copy would help me keep behavior consistent between MacOS and Linux, as it's a right pain to have to remember the flags that MacOS does / doesn't have.

\* Of note, I previously ran into the same issue with rust / strip / SIGKILL on homebrew

> I’d also like to understand how GNU binutils is being used in nixpkgs on Darwin. There’s not really a good reason to use it, especially if strip still causes problems with Mach-O binaries.

As noted, I'm using other tools in the package, not `strip` specifically.

> If Rust can’t be made to invoke an absolute-pathed strip

My suggestion at https://github.com/rust-lang/rust/issues/123114 was simply to prefix `PATH` with `/usr/bin:` (on MacOS specifically) (likely [here](https://github.com/rust-lang/rust/blob/47ecded3525392b77843534bed69b4302f9af8d2/compiler/rustc_codegen_ssa/src/back/link.rs#L1102)). As `strip` is the only binary that has given me a problem multiple times over multiple years across multiple system setups (and AFAIK the only tool that's being shelled out like this), it seems like this would be a simple (if inelegant) solution.

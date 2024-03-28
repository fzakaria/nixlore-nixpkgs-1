From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 15:07:16 +0000
Message-ID: <299606.c2025453807@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2025453807
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Purity is functionality

Sorry, I was trying to clarify in what sense @reckenrode was using "require" (break the build vs not best practice vs other) as the current situation with nix on darwin still does require reaching out to some extra-nix paths at times (libsystem, https://github.com/oxalica/rust-overlay/pull/149 -- someday I'll perhaps understand 10% of @reckenrode's work on this!).

Currently, rust is reaching out to "whatever `strip` is first on `PATH`". I had thought that having it look for `strip` (not affecting anything else) at "`/usr/bin/strip` if (`cfg(target_os = "macos")` and this path exists), otherwise fall back to the current behavior" seemed like an easy solution that would resolve the issue for myself and at least a few other MacOS + nix / homebrew users.

I suppose this would potentially break cross compilation through nix though (presuming rust goes in `nativeBuildInputs` and therefore `hostSystem` == `aarch64-darwin` and `targetSystem` == `...-linux` -- is that right?).

And regardless, I am starting to get the feeling that people with much more knowledge and experience think my suggestion is suboptimal, so I'll lay off 😆 Thanks for your patience!

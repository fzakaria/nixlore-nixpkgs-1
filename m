From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {easytier,lightningcss,minijinja,proto,qir-runner,tooling-language-server}: fix aarch64-linux build
Date: Fri, 07 Mar 2025 08:47:11 +0000
Message-ID: <387733.c2705866865@nixpkgs.nixlore.dev>
In-Reply-To: <387733@nixpkgs.nixlore.dev>
References: <387733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387733#issuecomment-2705866865
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be done at the `buildRustThingy` level? Seems a bit arbitrary to be repeating a one-liner across a swath of projects instead of making it a flag (or doing this automatically).

More often than not, a project's custom cargo config – in particular linker overrides – causes issues for Nix builds, so I'm inclined to agree.
Of course in that case, it should be possible to opt-out of this behavior.

It might be worth noting https://github.com/rust-lang/cargo/issues/8643 which would allow us to do so without having to delete any files.

Another option might be simply providing `aarch64-linux-gnu-gcc` as a symlink in all aarch64-linux Rust build environments, as that seems to be widely used in the Rust ecosystem.

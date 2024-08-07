From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Wed, 07 Aug 2024 16:11:15 +0000
Message-ID: <332957.c2273831546@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2273831546
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> teleport_15

I am somewhat inept in navigating Hydra. Could someone help me confirm whether `teleport_15` is actually broken because of the Rust bump?

The last real failure I could find using the link in https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2273131448 is [this one](https://hydra.nixos.org/build/265096848), which seems specific to `x86_64-darwin` and caused by nodejs failing to compile, if I'm reading this right.

Teleport 15.3.7 [does seem to be using a problematic version of the `time` crate](https://github.com/gravitational/teleport/blob/v15.3.7/Cargo.lock#L2735).

Edit: confirmed locally that it does not build.

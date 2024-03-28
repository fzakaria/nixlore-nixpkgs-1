From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 00:14:31 +0000
Message-ID: <299606.c2024184705@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2024184705
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe Cargo is the one that demands that we strip but rustc is the actually caller of strip, and there's already a rustc-wrapper in tree:

https://github.com/NixOS/nixpkgs/blob/5919d4081e2ef603b43b38bb8d923ecb24bbb78c/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh#L29

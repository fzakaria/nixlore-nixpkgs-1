From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change to cargo-auditable seems to break rust overlay
Date: Mon, 02 Nov 2026 17:26:57 +0000
Message-ID: <317323.c6583714017@nixpkgs.nixlore.dev>
In-Reply-To: <317323@nixpkgs.nixlore.dev>
References: <317323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317323#issuecomment-6583714017
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo and Rustc are tied together. Overriding just rustc and expecting our cargo to just work with it is not really expected. I don't think this fails anymore, but also do not expect anyone to go out of their way not to break it in the future. I recommend using the rust overlay without overlaying rustc & cargo from nixpkgs. But if you insist, then overlay both Cargo and Rustc. The main way I recommend using cargo and rustc from the binary overlay is in this manner:
```nix 
let 
pkgs = import <nixpkgs> { ... };
rustPlatform = pkgs.makeRustPlatform {
  rustc = pkgs.rust-bin.stable.latest.default;
  cargo = pkgs.rust-bin.stable.latest.default;
};
in
{
  my-thing = pkgs.callPackage ./my-thing.nix { inherit rustPlatform; };
  my-rg = pkgs.ripgrep.override { inherit rustPlatform; };
}
``

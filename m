From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby-3.3.8 cross (x86_64-linux -> aarch64-linux)
Date: Sun, 17 Aug 2025 17:09:46 +0000
Message-ID: <405767.c3194518425@nixpkgs.nixlore.dev>
In-Reply-To: <405767@nixpkgs.nixlore.dev>
References: <405767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405767#issuecomment-3194518425
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to fix it with an overlay like this:
```
  nixpkgs.overlays = [
    (_: super: {
      ruby_3_3 = super.ruby_3_3.overrideAttrs (old: {
        NIX_RUSTFLAGS =
          (old.NIX_RUSTFLAGS or "")
          + " --target ${super.stdenv.hostPlatform.rust.rustcTargetSpec}";
      });
    })
  ];
```
I've asked the ruby maintainer if this would be okay to upstream to nixpkgs, I'll PR if so. The idea is taken from mobile-nixos's fix

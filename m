From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc.libgcc: compare host and target platforms, rather than their triples
Date: Sat, 04 Nov 2023 03:21:40 +0000
Message-ID: <264976.c1793321915@nixpkgs.nixlore.dev>
In-Reply-To: <264976@nixpkgs.nixlore.dev>
References: <264976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264976#issuecomment-1793321915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @lilyball! Verifying this now.

I have verified that your test case (deflakified below) builds correctly at a37a7d2f1293ec3845717e388d12b9395b3efbd9
```
nix build --impure --expr 'let pkgs = import <nixpkgs> {
  crossOverlays = [(self: super: {
    glibcCross = super.glibcCross.overrideAttrs (old: {
      passthru = builtins.removeAttrs old.passthru [ "libgcc" ];
    });
  })];
}; in pkgs.pkgsLLVM.buildPackages.gcc.cc'
```

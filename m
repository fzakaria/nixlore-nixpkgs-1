From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: texmath
Date: Thu, 23 Jan 2025 18:14:41 +0000
Message-ID: <375884.c2610621881@nixpkgs.nixlore.dev>
In-Reply-To: <375884@nixpkgs.nixlore.dev>
References: <375884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375884#issuecomment-2610621881
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a complete working one, running into haskell problems I don't know how to fix. Here's what I had if it provides a jumping off point for someone else.

```nix
final: prev: {
    haskellPackages = prev.haskellPackages.override {
      overrides = self: super: {
        texmath_0_12_8_12 = super.texmath_0_12_8_12.override {
          typst-symbols = self.typst-symbols_0_1_7;
        };
        typst_0_6_1 = super.typst_0_6_1.override {
          typst-symbols = self.typst-symbols_0_1_7;
        };
        skylighting_0_14_5 = super.skylighting_0_14_5.override {
          skylighting-core = self.skylighting-core_0_14_5;
        };
        pandoc_3_6 = super.pandoc_3_6.override {
          commonmark-extensions = self.commonmark-extensions_0_2_5_6;
          commonmark-pandoc = self.commonmark-pandoc_0_2_2_3;
          skylighting = self.skylighting_0_14_5;
          skylighting-core = self.skylighting-core_0_14_5;
        };
      };
    };
  };
```

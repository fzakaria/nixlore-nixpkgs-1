From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: texmath
Date: Thu, 23 Jan 2025 15:11:05 +0000
Message-ID: <375884.c2610071414@nixpkgs.nixlore.dev>
In-Reply-To: <375884@nixpkgs.nixlore.dev>
References: <375884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375884#issuecomment-2610071414
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the pandoc_3_6-cli entry to 

```nix
  pandoc-cli_3_6 = super.pandoc-cli_3_6.overrideScope (
    self: super: {
      commonmark-extensions = self.commonmark-extensions_0_2_5_6;
      commonmark-pandoc = self.commonmark-pandoc_0_2_2_3;
      doclayout = self.doclayout_0_5;
      hslua-module-doclayout = self.hslua-module-doclayout_1_2_0;
      lpeg = self.lpeg_1_1_0;
      pandoc = self.pandoc_3_6;
      pandoc-lua-engine = self.pandoc-lua-engine_0_4;
      pandoc-lua-marshal = self.pandoc-lua-marshal_0_3_0;
      pandoc-server = self.pandoc-server_0_1_0_10;
      skylighting = self.skylighting_0_14_5;
      skylighting-core = self.skylighting-core_0_14_5;
      texmath = self.texmath_0_12_8_12;
      tls = self.tls_2_0_6;
      toml-parser = self.toml-parser_2_0_1_0;
      typst = self.typst_0_6_1;
      typst-symbols = self.typst-symbols_0_1_7;
    }
  );
```

should fix the dependencies for pandoc 3.6, but I get 

```
pandoc-cli-3.6' is not allowed to refer to the following paths:
         /nix/store/cx1pk3j091vfwkn36y8wbwdvizvma6ms-ghc-9.6.6
```

and I'm not sure what to do about this. Maybe someone else who knows more about the haskell packaging can ship in here.

We could also just revert back to 3.5, but 3.5 is no longer among the generated packages, so I guess that would require an update of the full generated set and seems like a more complicated ordeal.

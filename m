From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.hledger-lib_1_41
Date: Mon, 03 Feb 2025 23:03:10 +0000
Message-ID: <377564.c2632375194@nixpkgs.nixlore.dev>
In-Reply-To: <377564@nixpkgs.nixlore.dev>
References: <377564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377564#issuecomment-2632375194
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it locally with this overlay:

```nix
      (self: super: {
        haskellPackages = super.haskellPackages.override {
          overrides = hsSelf: hsSuper: {
            hledger_1_41 = hsSuper.hledger_1_41.override {
              hledger-lib = super.haskell.lib.doJailbreak hsSuper.hledger-lib_1_41;
            };
          };
        };
      })
```

It seems to pass all tests and works on my journal. So I might create a PR with this, although I'm not sure if there's a better solution. I'm not very well versed in the Haskell Nix ecosystem.

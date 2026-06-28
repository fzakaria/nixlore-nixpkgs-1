From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sun, 28 Jun 2026 15:38:44 +0000
Message-ID: <408414.c4826577930@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-4826577930
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just upgrading a flake to Nixpkgs 26.05 and ran into this.

It’s not obvious to me how to extend the grammar set after this change. I used to do
``` nix
prev.tree-sitter.override {
  extraGrammars = {
    tree-sitter-mylang.src = final.fetchFromGitHub {
      owner = "sellout";
      repo = "tree-sitter-mylang";
      rev = "0.1.0";
      hash = "sha256-fnSuRrFp5AfuBKBXmzijBssYvOHCUFjquuKbOrd1pBg=";
    };
  };
}
```
but `extraGrammars` doesn’t exist any more.

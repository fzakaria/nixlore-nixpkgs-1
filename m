From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Thu, 10 Apr 2025 13:10:38 +0000
Message-ID: <397010.c2792797805@nixpkgs.nixlore.dev>
In-Reply-To: <397010@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#issuecomment-2792797805
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you are right. Also darwin (for some reason) wipes out empty folders, while linux doesn't

```
{
  pkgs ? import ./. { },
}:
pkgs.fetchFromGitHub {
  owner = "atom-ocaml";
  repo = "tree-sitter-ocamllex";
  rev = "c5cf996c23e38a1537069fbe2d4bb83a75fc7b2f";
  hash = "sha256-QPsKD/9UN6HC4AXxzIfE6gTurNDwA2c4MbmLHzDJqb0=";
  postFetch = ''
    rm -rf $out/bindings/swift/TreeSitterOCamllex
    rm -rf $out/bindings/swift/TreeSitterOcamllex
    rm -rf $out/bindings/swift/TreeSitterOCamllexTests
    rm -rf $out/bindings/swift/TreeSitterOcamllexTests
  '';
}
```

But that still requires us to set a hash, so is it worth it?

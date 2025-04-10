From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Thu, 10 Apr 2025 12:56:33 +0000
Message-ID: <397010.c2792676928@nixpkgs.nixlore.dev>
In-Reply-To: <397010@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#issuecomment-2792676928
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> postFetch clean‐ups are a better solution (I’m not sure what you mean by “postFetch does not affect hash”).

I tried to use postFetch, but it still managed to keep the original hash and raise hash mismatch. Here is MRE
```nix
{
  pkgs ? import ./. {},
}:
 pkgs.fetchFromGitHub {
  owner = "atom-ocaml";
  repo = "tree-sitter-ocamllex";
  rev = "c5cf996c23e38a1537069fbe2d4bb83a75fc7b2f";
  # on darwin it gives sha256-L9SyGs7fY9cpbhMjhCEvqxYRlUixEWymMr4pMRPKbO0=
  # and on linux sha256-8KfkES6t8Jp1rKzrfLpJDau3absPCGQSLEzQJRjkFfI=
  hash = "";
  postFetch = ''
    rm $out/bindings/swift/TreeSitterOcamllex/ocamllex.h
    rm $out/bindings/swift/TreeSitterOcamllexTests/TreeSitterOcamllexTests.swift
  '';
}
```

Here is the diff between those results
```sh
~ ❯ diff -r /nix/store/linux-source /nix/store/darwin-source
Only in /nix/store/linux-source/bindings/swift: TreeSitterOcamllex
Only in /nix/store/linux-source/bindings/swift/TreeSitterOCamllex: ocamllex.h
Only in /nix/store/linux-source/bindings/swift: TreeSitterOcamllexTests
Only in /nix/store/linux-source/bindings/swift/TreeSitterOCamllexTests: TreeSitterOCamllexTests.swift
```

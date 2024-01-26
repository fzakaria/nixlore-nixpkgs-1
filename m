From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: fix stack overflow in genJqReplacementSnippet
Date: Fri, 26 Jan 2024 22:38:05 +0000
Message-ID: <284027.c1912787714@nixpkgs.nixlore.dev>
In-Reply-To: <284027@nixpkgs.nixlore.dev>
References: <284027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284027#issuecomment-1912787714
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test.nix (place in your nixpkgs checkout and run `nix eval -f test.nix`):
```nix
let
  pkgs = import ./. {};
  lib = import ./lib;
  utils = import ./nixos/lib/utils.nix {  inherit pkgs lib; config = {}; };
in
  utils.genJqSecretsReplacementSnippet { foo = pkgs.hello; } "config.json"

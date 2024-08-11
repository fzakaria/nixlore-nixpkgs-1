From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-sql: fix source hash
Date: Sun, 11 Aug 2024 13:34:50 +0000
Message-ID: <332824.c2282763492@nixpkgs.nixlore.dev>
In-Reply-To: <332824@nixpkgs.nixlore.dev>
References: <332824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332824#issuecomment-2282763492
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's fun, there must be some casing differences in some filenames so the hash ends up different on mac and linux :(

NixOS:
```
❯ nurl https://github.com/derekstride/tree-sitter-sql b8175006d9c8120d41cf40a4ef3711bbbbc08973

$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:derekstride/tree-sitter-sql/b8175006d9c8120d41cf40a4ef3711bbbbc08973
fetchFromGitHub {
  owner = "derekstride";
  repo = "tree-sitter-sql";
  rev = "b8175006d9c8120d41cf40a4ef3711bbbbc08973";
  hash = "sha256-idQB8Wqw7lvU192y7+UgFvcwlmY71/mu9jJ4hRc4ud4=";
}
```

macOS:
```
❯ nurl https://github.com/derekstride/tree-sitter-sql b8175006d9c8120d41cf40a4ef3711bbbbc08973

$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:derekstride/tree-sitter-sql/b8175006d9c8120d41cf40a4ef3711bbbbc08973
fetchFromGitHub {
  owner = "derekstride";
  repo = "tree-sitter-sql";
  rev = "b8175006d9c8120d41cf40a4ef3711bbbbc08973";
  hash = "sha256-ZURUEd7TokBIVVejRoBiXMQ1XwUEgMnzOhQiV+Tdpk0=";
}
```

Edit: Oh treesitter grammars are all redefined inside nvim-treesitter and don't use the same derivations as tree-sitter-grammars.

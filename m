From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-language-pack: 0.6.1 -> 0.7.3
Date: Mon, 19 May 2025 15:14:31 +0000
Message-ID: <408080.c2891403919@nixpkgs.nixlore.dev>
In-Reply-To: <408080@nixpkgs.nixlore.dev>
References: <408080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408080#issuecomment-2891403919
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build success with:

```nix
prePatch = ''
  # Remove the packaged bindings, which only work on Linux and prevent the build from succeeding
  # https://github.com/Goldziher/tree-sitter-language-pack/issues/46
  rm -rf tree_sitter_language_pack/bindings/*.so
'';
```

From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: add fhs passthru
Date: Fri, 06 Sep 2024 21:18:43 +0000
Message-ID: <339852.c2334824685@nixpkgs.nixlore.dev>
In-Reply-To: <339852@nixpkgs.nixlore.dev>
References: <339852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339852#issuecomment-2334824685
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution is to have `rustup` in my user environment (and used that to install rust-analyzer) and this in zed's config, which is working beautifully:
```json
  "lsp": {
    "rust-analyzer": {
      "binary": {
        "path": "/run/current-system/sw/bin/bash",
        "arguments": ["-c", "if [ -e flake.nix ]; then nix develop --command rust-analyzer; else rust-analyzer; fi"]
      }
    }
  }
```

Rust-analyzer in particular is problematic since the rustup version at least is just a shim that invokes rustup to first locate/update the binary corresponding to the right toolchain for the project. The indirection through bash is so that I can run rust-analyzer in a nix dev shell that contains system dependencies (since I usually set up a flake.nix whenever I have external deps).

I'm not sure how rust-analyzer behaves if you don't use rustup for it though.

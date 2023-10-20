From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: nixStatic has dependencies in /nix/store
Date: Fri, 20 Oct 2023 08:08:31 +0000
Message-ID: <262007.c1772276296@nixpkgs.nixlore.dev>
In-Reply-To: <262007@nixpkgs.nixlore.dev>
References: <262007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262007#issuecomment-1772276296
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a nix issue, not a nixpkgs one

https://github.com/NixOS/nix/blob/e58566a057692bbfbd30a6639248adfcf81df108/src/nix-channel/nix-channel.cc#L146

there's many usages of `runProgram(settings.nixBinDir`

Try `export NIX_BIN_DIR=$(dirname $(type -p nix))`

weirdly the variable is not documented anywhere nor is it mentioned in any issue

https://github.com/search?q=%2F%5CbNIX_BIN_DIR%2F+NOT+is%3Afork&type=code

Maybe the code could be changed to re-execute itself with a different argv0?

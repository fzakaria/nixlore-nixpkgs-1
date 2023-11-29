From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Wed, 29 Nov 2023 15:07:05 +0000
Message-ID: <269551.c1832075822@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1832075822
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we just have different definitions of user-friendliness. I tend to like clear errors that do not require googling. For instance, just googling "/bin/bash: no such file or directory" points you to [this](https://unix.stackexchange.com/questions/27054/bin-bash-no-such-file-or-directory), and the first two answers are like `the script was created in windows and an extra \r has been added at the end of the line`, which is clearly not the case. An error like:
```
Error: Nix made the choice not to provide /bin/bash to limit impure side effects. If you want to use bash, either:
- use `/usr/bin/env bash`
- set `export NIX_ENABLE_BIN_BASH=true`
- set `some.options.to.enable.bin.bash = true;` in your configuration.nix,
- or package your script properly in a nix derivation [link to doc].
```
would more closely match what I call user friendly (and to be honest , I agree that it is weird to provide `/usr/bin/env bash` but not `/bin/bash` but it is another question)

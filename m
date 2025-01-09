From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Thu, 09 Jan 2025 10:15:19 +0000
Message-ID: <355486.c2579697954@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2579697954
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put together an example repository, maybe it helps. You can find it here https://github.com/cideM/clang_issue

If I set `DEVELOPER_DIR=` then the linker fails, if I unset it, `git` breaks. But considering that the second case (`git` breaking) should be fixed soon, I'm not actually sure if there's anything to be done here!

```shell
$ cat .envrc
use flake

export DEVELOPER_DIR=

$ echo $DEVELOPER_DIR

$ c++ ./main.cpp -o program
Multiple conflicting values defined for DEVELOPER_DIR_aarch64_apple_darwin
Existing value is
Attempting to set to /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3 via DEVELOPER_DIR
clang++: error: linker command failed with exit code 1 (use -v to see invocation)

$ echo "use flake" > .envrc

$ cat .envrc
use flake

$ echo $DEVELOPER_DIR
/nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3

$ c++ ./main.cpp -o program

$ which c++
/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/c++
```

after removing `export DEVELOPER_DIR=` from `.envrc` all my interactive `git` commands are broken again (which should soon though).

From: "boltlessengineer" <boltlessengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpm: fix incorrect config paths by referencing janet store path
Date: Sun, 08 Jun 2025 09:56:41 +0000
Message-ID: <414808.c2953846650@nixpkgs.nixlore.dev>
In-Reply-To: <414808@nixpkgs.nixlore.dev>
References: <414808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414808#issuecomment-2953846650
X-GitHub-Login: boltlessengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because all jpm paths are pointing to nix store, running `jpm install`, `jpm build` will require setting `JANET_TREE` to user-local directories like `$HOME/.jpm`:

```
$ jpm install sh --tree=$HOME/.jpm

$ JANET_TREE=$HOME/.jpm jpm janet
repl:1:> (use sh)
repl:2:> ($ echo "hello world")
hello world
nil
```

From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: log hooks as they run (take II)
Date: Mon, 10 Jun 2024 03:08:52 +0000
Message-ID: <310387.r2106537662@nixpkgs.nixlore.dev>
In-Reply-To: <310387@nixpkgs.nixlore.dev>
References: <310387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310387#pullrequestreview-2106537662
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM tested with nix-shell on master
```console
$ curl -L https://github.com/NixOS/nixpkgs/pull/310387.patch | git apply
$ cat test.sh
#!/usr/bin/env nix-shell
#! nix-shell -i bash --pure
#! nix-shell -p hello
hello
$ NIX_PATH=nixpkgs=`pwd` ./test.sh  | tee stdout.log
[...]
$ cat stdout.log
Hello, world!
```

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>

From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bundlerEnv:_can=E2=80=99t_use_more_than_one_gem_from_the_sa?= =?utf-8?q?me_Git_repo?=
Date: Wed, 11 Sep 2024 19:48:50 +0000
Message-ID: <339783.c2344575158@nixpkgs.nixlore.dev>
In-Reply-To: <339783@nixpkgs.nixlore.dev>
References: <339783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339783#issuecomment-2344575158
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve found a workaround.

Instead of this:
```nix
bundlerEnv {
  attrs …;
}
```
Do this:
```nix
bundlerEnv {
  attrs …;
  ignoreCollisions = true;
}
```

Now I am wondering if the default in nixpkgs should be changed from `ignoreCollisions ? false` to `ignoreCollisions ? true`, since Bundler itself doesn’t seem to care anyway (e.g., when more than one gem in the bundle provides the same `bin/` script, one gem wins and the rest are ignored). If not that, then at least the [message from `buildEnv`](https://github.com/NixOS/nixpkgs/blob/652ac0e378d0b868027f0cb9d3538951e712b73f/pkgs/build-support/buildenv/builder.pl#L187) should be changed, to something that alludes to the `ignoreCollisions` argument, as a helpful hint.

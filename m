From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Sat, 08 Mar 2025 11:23:55 +0000
Message-ID: <370473.c2708219501@nixpkgs.nixlore.dev>
In-Reply-To: <370473@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#issuecomment-2708219501
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A baikal
/nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1
$ ls /nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1/
share
$ /nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1/share/php/baikal/vendor/bin/sabredav --help
/nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1/share/php/baikal/vendor/sabre/dav/bin/sabredav: line 2: php: command not found
```

what's the intended way to use/run this? my intuition is that two things need to happen:
1. wrap the binaries such that their dependencies (php, etc) are available on PATH (e.g. use `makeWrapper`/`wrapProgram`).
2. symlink the binaries into `$out/bin`. if there's anything else important in `share/php/bakail/...` make sure it's made available in a standard output location too (e.g. if it builds manpages then install those to `$out/share/man`, etc).

i don't know php idioms so if there's a different way this is supposed to be used just give me some steps to launch it and test basic functionality.

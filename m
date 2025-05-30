From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.56.1 -> 0.56.2
Date: Fri, 30 May 2025 13:00:21 +0000
Message-ID: <412310.r2881293227@nixpkgs.nixlore.dev>
In-Reply-To: <412310@nixpkgs.nixlore.dev>
References: <412310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412310#pullrequestreview-2881293227
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

Tested manually, works well:
```shell
$ nix build github:r-ryantm/nixpkgs/7605f91e9199ee0ac87ea5764dfb69cba195c820#swiftformat
$ ./result/bin/swiftformat --version
0.56.2
$ echo "class test{}" > test.swift
$ ./result/bin/swiftformat --swiftversion 5.8 test.swift
Running SwiftFormat...
SwiftFormat completed in 0.01s.
1/1 files formatted.
$ cat test.swift
class test {}
$ ./result/bin/swiftformat --swiftversion 5.8 test.swift
Running SwiftFormat...
SwiftFormat completed in 0s.
0/1 files formatted.
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>

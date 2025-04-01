From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Tue, 01 Apr 2025 07:56:53 +0000
Message-ID: <393857.c2768507763@nixpkgs.nixlore.dev>
In-Reply-To: <393857@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#issuecomment-2768507763
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ISTM that `coreutils` are broken on `aarch64-linux` with this change - i had to do `doCheck = false;` to make them build

the test failing was:

```
ERROR: tests/ls/acl
===================

acl.sh: set-up failure:
ERROR tests/ls/acl.sh (exit status: 99)
```

But the `coreutils` `aarch64-linux` build went just fine in the CI - https://logs.ofborg.org/?key=nixos/nixpkgs.393857&attempt_id=386a2662-3de9-4881-b25a-42299f7ac29a so I guess the build failure has to do something with my setup

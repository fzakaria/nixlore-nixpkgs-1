From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: support aarch64-darwin as a hostPlatform
Date: Sun, 01 Sep 2024 03:15:36 +0000
Message-ID: <328712.c2323143180@nixpkgs.nixlore.dev>
In-Reply-To: <328712@nixpkgs.nixlore.dev>
References: <328712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328712#issuecomment-2323143180
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks `availableOn` check for whether gdb is supported, making it hard to "enable gdb if the platform support it" without `tryEval`.

Reproduce:
`nix-instantiate --eval --expr 'with import ./. { system="aarch64-darwin"; }; lib.meta.availableOn stdenv.hostPlatform gdb'`

It used to return `false` but now abort with an assertion failure.

Discovered on CI: https://github.com/oxalica/nil/actions/runs/10650054468/job/29520968679

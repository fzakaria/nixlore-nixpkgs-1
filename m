From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix useMoldLinker when cross compiling
Date: Mon, 12 May 2025 18:29:36 +0000
Message-ID: <400749.c2873598472@nixpkgs.nixlore.dev>
In-Reply-To: <400749@nixpkgs.nixlore.dev>
References: <400749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400749#issuecomment-2873598472
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherrypicked this onto #400734, got this when running on x86_64-linux.

```shell
❯ nix-build -K --expr 'with import "${./.}" { crossSystem = { config = "aarch64-unknown-linux-gnu"; }; }; hello.override { stdenv = useMoldLinker stdenv; }' && strings result/bin/hello | grep mold
/nix/store/vdcwp8jwl9561v5b5hjq537vnsshcdya-hello-aarch64-unknown-linux-gnu-2.12.1
mold 2.37.1 (compatible with GNU ld)
```

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Wed, 06 Nov 2024 16:52:03 +0000
Message-ID: <353952.rc1831397751@nixpkgs.nixlore.dev>
In-Reply-To: <353952.rc1830402222@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev> <353952.rc1830402222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#discussion_r1831397751
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix

Doesn't work and there's already `-Wno-error` 

```
nix-repl> pkgsCross.aarch64-multiplatform.jdk8.NIX_CFLAGS_COMPILE
"-Wno-error=deprecated-declarations -fno-lifetime-dse -fno-delete-null-pointer-checks -std=gnu++98 -Wno-error -Wno-error=register"
```

Can't spot relevant Werrors in the source code

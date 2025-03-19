From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.stdenv: lift out of scope
Date: Wed, 19 Mar 2025 01:07:41 +0000
Message-ID: <370781.c2735054209@nixpkgs.nixlore.dev>
In-Reply-To: <370781@nixpkgs.nixlore.dev>
References: <370781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370781#issuecomment-2735054209
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken cross:

before:
```
nix-repl> pkgsCross.x86_64-freebsd.qt6Packages.accounts-qt.stdenv.hostPlatform.config
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
"x86_64-unknown-freebsd"
```

after:
```
nix-repl> pkgsCross.x86_64-freebsd.qt6Packages.accounts-qt.stdenv.hostPlatform.config
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
"x86_64-unknown-linux-gnu"
```

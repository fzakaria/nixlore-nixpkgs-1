From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby 3.3 cross
Date: Fri, 11 Oct 2024 17:12:33 +0000
Message-ID: <347758.c2407821145@nixpkgs.nixlore.dev>
In-Reply-To: <347758@nixpkgs.nixlore.dev>
References: <347758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347758#issuecomment-2407821145
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to "fix" it:
```
nix-build -E 'with import <nixpkgs> {}; pkgsCross.musl64.ruby_3_3.overrideAttrs (old: { postInstall = old.postInstall + "find $out/${old.passthru.gemPath} -name exts.mk -delete"; })'
```

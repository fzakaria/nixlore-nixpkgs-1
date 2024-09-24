From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Tue, 24 Sep 2024 23:45:42 +0000
Message-ID: <344325.c2372582319@nixpkgs.nixlore.dev>
In-Reply-To: <344325@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#issuecomment-2372582319
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/24959f933187217890b206788a85bfa73ba75949/pkgs/build-support/go/module.nix#L201-L204

Yes, I'm aware. But this is not enough. For example:
```
$ nix build --impure --expr  '(import <nixpkgs> {}).fzf.overrideAttrs (oldAttrs: { hardeningEnable = ["pie"]; })'
error: builder for '/nix/store/db99q432j9z6dabwd5391d5rj30iyzj9-fzf-0.55.0.drv' failed with exit code 1;
       last 10 log lines:
       > Building subPackage .
       > Building subPackage ./src
       > Building subPackage ./src/algo
       > Building subPackage ./src/protector
       > Building subPackage ./src/tui
       > Building subPackage ./src/util
       > Running phase: checkPhase
       > fork/exec /build/go-build3493889823/b001/src.test: no such file or directory
       > FAIL	github.com/junegunn/fzf/src	0.001s
       > FAIL
       For full logs, run 'nix log /nix/store/db99q432j9z6dabwd5391d5rj30iyzj9-fzf-0.55.0.drv'.
 ```

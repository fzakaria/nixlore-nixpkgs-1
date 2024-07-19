From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.copilot: trivialBuild -> melpaBuild
Date: Fri, 19 Jul 2024 10:30:13 +0000
Message-ID: <327952.c2238862186@nixpkgs.nixlore.dev>
In-Reply-To: <327952@nixpkgs.nixlore.dev>
References: <327952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327952#issuecomment-2238862186
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f5380ca553a9f988fe47b99e28ed6b9975a375fa breaks copilot for me.  To test:
```
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f5380ca553a9f988fe47b99e28ed6b9975a375fa.tar.gz --expr "(import <nixpkgs> {}).emacsPackages.emacsWithPackages (epkgs: [epkgs.copilot])" && result/bin/emacs -q --eval "(use-package copilot)"
[...]
 ■  Error (use-package): copilot/:catch: Cannot open load file: No such file or directory, s
```
On the previous commit (639c992f0405 (emacsPackages.copilot: trivialBuild -> melpaBuild, 2024-07-17)), it works fine:
```
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/639c992f0405592984c65e7766c8c23d3be5cf16.tar.gz --expr "(import <nixpkgs> {}).emacsPackages.emacsWithPackages (epkgs: [epkgs.copilot])" && result/bin/emacs -q --eval "(use-package copilot)"
```

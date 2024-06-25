From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.withPackages: relax dependency resolution
Date: Tue, 25 Jun 2024 07:37:28 +0000
Message-ID: <321750.c2188194744@nixpkgs.nixlore.dev>
In-Reply-To: <321750@nixpkgs.nixlore.dev>
References: <321750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321750#issuecomment-2188194744
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> confirmation that `texliveFull.withPackages (_: [ newminted ])` actually works as I'd like it to (I'll try to check it myself when I can).

Oh, this is _very_ easy to test:
```nix
nix-repl> (texliveInfraOnly.withPackages (_: [ { pname = "scheme-infraonly"; } ])).requiredTeXPackages
[ ]
```
Passing `pname = "kpathsea"` has a similar effect. It works!

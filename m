From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Sat, 20 Jul 2024 14:30:19 +0000
Message-ID: <313420.c2241169355@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#issuecomment-2241169355
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus, the user may not add extensions not yet packaged on nixpkgs in a simple manner to its pass derivation.

why not?
```nix
let pkgs = import <nixpkgs> {}; in
pkgs.pass.withExtensions (ext: [ ext.audit pkgs.stuff-from-my-overlay ])
```
should do I think?

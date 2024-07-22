From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Mon, 22 Jul 2024 21:08:45 +0000
Message-ID: <313420.c2243818606@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#issuecomment-2243818606
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thus, the user may not add extensions not yet packaged on nixpkgs in a simple manner to its pass derivation.
>
> why not?
>
> ```nix
> let pkgs = import <nixpkgs> {}; in
> pkgs.pass.withExtensions (ext: [ ext.audit pkgs.stuff-from-my-overlay ])
> ```
>
> should do I think?

You're right. The background behind this PR was to facilitate overlays to expand the derivations available on `ext` --- they would overlay pass as something like ```pass.override (_: { extraExtensions = { myExt = <drv>; };}``` ---, but one can do what as did in the above example.

Do you still think this PR would be worth it?

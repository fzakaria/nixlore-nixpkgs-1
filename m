From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Sun, 27 Apr 2025 21:49:49 +0000
Message-ID: <401565.c2833655681@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2833655681
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * TBD (see this discussion: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061269753) if we should escape env var references like this:
> 
> ```
> conf-dir = "${HOME}/.config"
> ```
> 
> I fear if we don't, users will be surprised when they try to set string
> options to literal values that happen to look like `${...}`. It would also be
> nice to have some mechanism for people to truly include env var references,
> though. Hopefully there's prior art in `pkgs.formats` we can pattern off of here.

I think it's very unlikely for users to want to include strings that look like `${...}` without them _intentionally_ wanting to use either nix's interpolation or libconfuse's shell-style variable syntax.

I guess the question is is it more or less surprising for us to escape the user's attempt at a variable ref?

For example, if I were to configure `foo = "\${HOME}/bar"` in nix, it's probably because I'm _intentionally_ trying to use the variable `$HOME`. Therefore I'd expect this to be serialised as `foo = "${HOME}/bar"` not `foo = "\${HOME}/bar"`.

Do you have any examples where **not** escaping the `${` would be more surprising?

Admittedly, the potential confusion is not helped by nix and libconfuse both using the same syntax for different things. You'd have to escape the `${` in a nix string to avoid nix treating it as an interpolated expression.

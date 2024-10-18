From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault when loading a package in R on Mac M1
Date: Fri, 18 Oct 2024 07:54:08 +0000
Message-ID: <293777.c2421724148@nixpkgs.nixlore.dev>
In-Reply-To: <293777@nixpkgs.nixlore.dev>
References: <293777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293777#issuecomment-2421724148
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @jbedo Can we change to not inheriting `R_LIBS_USER`, which is the default on both macOS and linux for nix R builds, if it exists? It causes a lot of pain and runtime impurity by default, which should really be avoided. We use `R_LIBS_SITE` in nix. Shall i make a separate issue for it? @kaneplusplus we have `rix::rix_init()` that writes a custom `.Rprofile` that removes `R_LIBS_USER` from .libPaths() by default. It works, but i really would like that R packaged in nixpkgs has a better default.
> 
> I don't think that's a good idea, there are users that rely on that functionality. I also generally prefer to keep behaviour as close to upstream as possible. We already have ways to increase purity (e.g., the `--pure`) flag.

`nix-shell --pure` does not change the system-polluted `.libPaths()`, since its a runtime purity problem. I still think its a bad idea to have this default.

1. it puts offnew nix R users and future contributors, because its just an unpleasant experience if you are not a computer scientist and want to learn about nix and profit from it. We have seen quite some issues ourselves and seen people struggling with segfaults and unnoticed package loads from an existing R user library on the host system.
2. its so easy if users rely on that functionality to just set `.libPaths()` to include `R_LIBS_USERS`. What use cases do see that cannot be tackled otherwise?

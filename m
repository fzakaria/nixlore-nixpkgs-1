From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault when loading a package in R on Mac M1
Date: Thu, 10 Oct 2024 04:36:19 +0000
Message-ID: <293777.c2403977299@nixpkgs.nixlore.dev>
In-Reply-To: <293777@nixpkgs.nixlore.dev>
References: <293777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293777#issuecomment-2403977299
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jbedo Can we change to not inheriting `R_LIBS_USER`, which is the default on both macOS and linux for nix R builds, if it exists? It causes a lot of pain and runtime impurity by default, which should really be avoided. We use `R_LIBS_SITE` in nix. Shall i make a separate issue for it? @kaneplusplus we have `rix::rix_init()` that writes a custom `.Rprofile` that removes `R_LIBS_USER` from .libPaths() by default. It works, but i really would like that R packaged in nixpkgs has a better default.

I don't think that's a good idea, there are users that rely on that functionality. I also generally prefer to keep behaviour as close to upstream as possible. We already have ways to increase purity (e.g., the `--pure`) flag.

From: "koraa" <koraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lunarvim wrapper script pulling in rust packages breaks `nix develop` workflow
Date: Thu, 08 Aug 2024 19:53:56 +0000
Message-ID: <333285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333285
X-GitHub-Login: koraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ProminentRetail @lebensterben,

I tend to start LunarVim from within a `nix develop` environment to get all the rust packages I am using. This was working fine until I moved to installing LunarVim via nix home manager on Tuesday.

Since then, `rust-analyzer` run via lvim and `cargo build` where overwriting each other's builds.

I figured out that this was caused by the lvim wrapper script pulling in a bunch of rust dependencies (my particular lvim wrapper script is [attached](https://github.com/user-attachments/files/16552713/lvim-wrapper.sh.txt)). The build environments where slightly different, so cargo had to rebuild the dependencies.

Essentially, the `nix develop` environment was not properly carried into LunarVim due to the wrapper script.

The issue was fixed by running `.lvim-wrapped` instead of `lvim`.

I am unsure whether this is desired behaviour; you could argue that I should pull in my `nix develop` environment in some other way.

In any case, the behavior was surprising and quite confusing; it took me a couple of hours to figure out.

Anyway, thank you for maintaining the LunarVim package, its much appreciated.

---

*Apologies for forgoing the usual issue questionnaire; I started adding them but the information mostly makes this issue harder to understand. Even reproducing this is quite involved and frankly unnecessary at this point – the root cause is already identified after all.

1. install lunarVim through nix
2. set up a configuration using [rustaceanvim](https://github.com/mrcjkb/rustaceanvim)
3. clone my Rosenpass PR
4. use nix-develop
5. run lvim
6. Make sure the rust-analyzer analyzes the project
7. run `cargo check -v`, it will rebuild

To fix:

Run `.lvim-wrapped` instead of `lvim` in step 5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333285

From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blanket: 0.6.0 -> 0.7.0
Date: Wed, 01 May 2024 16:11:17 +0000
Message-ID: <308159.c2088695884@nixpkgs.nixlore.dev>
In-Reply-To: <308159@nixpkgs.nixlore.dev>
References: <308159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308159#issuecomment-2088695884
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh ran `nixpkgs-review` against NixOS/nixpkgs@c10b1bb0 (which is where the `nixos-unstable-small` branch is at currently on my flake), and this was the result of the build
```
blanket> [49/50] Generating data/resources/blueprints with a custom command
blanket> FAILED: data/resources
blanket> /nix/store/63sam12i6zzcv5z644xpyzrhyji01c7c-blueprint-compiler-0.12.0/bin/blueprint-compiler batch-compile data/resources/. ../data/resources ../data/resources/about.blp ../data/resources/preferences.blp ../data/resources/preset-chooser.blp ../data/resources/preset-dialog.blp ../data/resources/preset-row.blp ../data/resources/sound-context-menu.blp ../data/resources/shortcuts.blp ../data/resources/sound-item.blp ../data/resources/volume-row.blp ../data/resources/window.blp
blanket> error: Namespace Adw does not contain a type called AboutDialog
blanket> at ../data/resources/about.blp line 4 column 5:
blanket>    4 |Adw.AboutDialog about {
blanket>      |    ^
blanket> hint: Did you check your spelling?
blanket> hint: Are your dependencies up to date?
blanket>
blanket> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/y2n2dwyv7ahj3q3wiilvbyhmm7x0z17s-blanket-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED: data/resources
       > /nix/store/63sam12i6zzcv5z644xpyzrhyji01c7c-blueprint-compiler-0.12.0/bin/blueprint-compiler batch-compile data/resources/. ../data/resources ../data/resources/about.blp ../data/resources/preferences.blp ../data/resources/preset-chooser.blp ../data/resources/preset-dialog.blp ../data/resources/preset-row.blp ../data/resources/sound-context-menu.blp ../data/resources/shortcuts.blp ../data/resources/sound-item.blp ../data/resources/volume-row.blp ../data/resources/window.blp
       > error: Namespace Adw does not contain a type called AboutDialog
       > at ../data/resources/about.blp line 4 column 5:
       >    4 |Adw.AboutDialog about {
       >      |    ^
       > hint: Did you check your spelling?
       > hint: Are your dependencies up to date?
       >
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/y2n2dwyv7ahj3q3wiilvbyhmm7x0z17s-blanket-0.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/n0l5h6yg3085mxf6lqfbfm6gchyc9mrl-review-shell.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/y2n2dwyv7ahj3q3wiilvbyhmm7x0z17s-blanket-0.…
┣━ Dependency Graph:
┃ ┌─ ⚠ blanket-0.7.0 failed with exit code 1 after ⏱ 2s in buildPhase
┃ ⏸ review-shell
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 1 │ ⚠ Exited after 1 build failures at 11:02:06 after 6s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/308159

1 package failed to build:
blanket

Result of `nixpkgs-review pr 308159` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
<details>
  <summary>1 package failed to build:</summary>
  <ul>
    <li>blanket</li>
  </ul>
</details>
```

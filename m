From: "TheGlitch76" <TheGlitch76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Append PATH in wrapper script
Date: Tue, 22 Apr 2025 03:18:52 +0000
Message-ID: <400665.c2819960161@nixpkgs.nixlore.dev>
In-Reply-To: <400665@nixpkgs.nixlore.dev>
References: <400665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400665#issuecomment-2819960161
X-GitHub-Login: TheGlitch76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many users, including myself, use envrc and there is no issue.

Yeah, I thought that was weird too! I should have included a minimal example, I got so caught up in figuring out the nixpkgs style I didn't write a good PR description 😅 .

For others:
The behavior I am describing is `$out/bin` (typically `/nix/store/<hash>emacs-packages-deps/bin` vanishes from `exec-path` with some packages, including the `envrc` package. To see the behavior, compare `exec-path` before and after running `M-x envrc-allow` in a project with a `.envrc` file. Note that the `...emacs-packages-deps/bin` disappears.

As to why this is a problem, consider an emacs install like this:
```nix
((pkgs.emacsPackagesFor emacs).emacsWithPackages (
  epkgs: [ pkgs.cowsay ] # or any useful package not available on the user's path
))
```
Assume `envrc` is installed by some means. I use Doom, so I'm not sure what the "correct" Nix way would be.

The bug is that `cowsay` is not executable once inside a direnv in Emacs. The reproduction steps would be:
1. Open Emacs
2. Run `M-: (call-process "cowsay")`, note that it does not fail
3. Open a project, import the direnv with `M-x envrc-allow`
4. Run `M-: (call-process "cowsay")`, note it now fails with `(file-missing "Searching for program" "No such file or directory" "cowsay")`

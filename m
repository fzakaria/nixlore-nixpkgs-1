From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.catppuccin: resulting derivation is older version than version specified in nixpkgs-unstable
Date: Wed, 26 Feb 2025 14:49:08 +0000
Message-ID: <385119.c2685289821@nixpkgs.nixlore.dev>
In-Reply-To: <385119@nixpkgs.nixlore.dev>
References: <385119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385119#issuecomment-2685289821
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well predictably on my machine I see the same results, i.e. a pile of `.sh` files, which is a little confusing given the current source for catppuccin tmux is v2.1.2.

But that does indeed look wrong. If I use `nurl` to fetch the latest source I get a different hash:

```
❯ nix run nixpkgs#nurl -- https://github.com/catppuccin/tmux v2.1.2
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:catppuccin/tmux/v2.1.2
fetchFromGitHub {
  owner = "catppuccin";
  repo = "tmux";
  rev = "v2.1.2";
  hash = "sha256-vBYBvZrMGLpMU059a+Z4SEekWdQD0GrDqBQyqfkEHPg=";
}
```

vs the current hash in `pkgs/misc/tmux-plugins/default.nix`:

```
catppuccin = mkTmuxPlugin rec {
    pluginName = "catppuccin";
    version = "2.1.2";
    src = fetchFromGitHub {
      owner = "catppuccin";
      repo = "tmux";
      rev = "v${version}";
      hash = "sha256-EHinWa6Zbpumu+ciwcMo6JIIvYFfWWEKH1lwfyZUNTo=";
    };
```

Apologies for closing early, lemme open a PR to try and correct this.

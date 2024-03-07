From: "scoiatael" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.0 -> 1.1.1
Date: Thu, 07 Mar 2024 12:22:47 +0000
Message-ID: <293731.c1983398828@nixpkgs.nixlore.dev>
In-Reply-To: <293731@nixpkgs.nixlore.dev>
References: <293731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293731#issuecomment-1983398828
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively adding '*' to `ln` invocation in configurePhase fixes the problem:
```
    ln -s $(pwd)/src*/fzftab.c zsh-${zsh.version}/Src/Modules/
    ln -s $(pwd)/src*/fzftab.mdd zsh-${zsh.version}/Src/Modules/
```
(because of nix case hack, `src` becomes `src~nix~case~hack~1` on case-insensitive fs)
this works for me: https://github.com/scoiatael/dotfiles/blob/master/packages/fzf-tab/default.nix#L13-L14

From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: 5.8.3 -> 6.0.1
Date: Thu, 12 Dec 2024 06:05:35 +0000
Message-ID: <364465.c2537894311@nixpkgs.nixlore.dev>
In-Reply-To: <364465@nixpkgs.nixlore.dev>
References: <364465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364465#issuecomment-2537894311
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I forgot about this issue and figured out the cause. The submodule was not being recognized since we were installing the file to a new directory without the submodule present in that directory. Rookie mistake.

This might be a little insane, but this will make it work:
```nix
    mkdir -p $out/share/zsh/zsh-abbr
    ln -s $src/zsh-abbr.plugin.zsh $out/share/zsh/zsh-abbr/
```

I will write a proper PR and replace the current existing draft and this PR later today.

From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-fzf-tab fails at startup
Date: Tue, 07 Nov 2023 11:05:26 +0000
Message-ID: <265955.c1798288554@nixpkgs.nixlore.dev>
In-Reply-To: <265955@nixpkgs.nixlore.dev>
References: <265955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265955#issuecomment-1798288554
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I increased my understanding and I have a proposition. 
Afaik it doesn't make any sense to have zsh-fzftab installed without zsh. 
And the both need to be compiled with the same version of glibc. 

How about we make some kind of plugin system for zsh like it has been done for treesitter:
```
(nvim-treesitter.withPlugins (
        plugins:
          with plugins; [
            tree-sitter-comment]))
```

This way, users would be forced to defined zsh-fzftab in the context of zsh derivation which would ensure that both of them use the same version of glibc. Wdyt?

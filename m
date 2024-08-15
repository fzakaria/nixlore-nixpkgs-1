From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: Install shell completions for bash, zsh and fish
Date: Thu, 15 Aug 2024 14:53:10 +0000
Message-ID: <334848.c2291446849@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848#issuecomment-2291446849
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I want to look into fish completion once bash and ZSH completion works. I ran `nixpkgs-review pr 334848` but the completion doesn't work in the created shell. I have to look into that first. Or do you have any idea why it doesn't work?

I didn't include fish completion yet, since there is no `autocomplete.fish` in https://gitea.com/gitea/tea/src/branch/main/contrib. I looked into the code and the fish completion gets generated dynamically: https://gitea.com/gitea/tea/src/branch/main/cmd/autocomplete.go#L112

Currently there is no way to just print the completion script, so I think I have to run `tea autocomplete fish` and then install the script from `$XDG_CONFIG_HOME/fish/conf.d/tea_completion.fish`. (Edit: I just pushed this change, too, but I didn't test it yet)

I think I'm closing in on the problem: `tea` says to source the completion scripts like `PROG=tea source "/home/me/.config/tea/autocomplete.zsh"`. Sourcing the script without setting `PROG` does not work. Is it possible to tell `installShellCompletion` to set `PROG`, or do I need to patch or wrap the completion scripts (and which would you prefer? patching or wrapping?)

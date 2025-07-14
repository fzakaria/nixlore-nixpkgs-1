From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 12:26:44 +0000
Message-ID: <424987.r3016142059@nixpkgs.nixlore.dev>
In-Reply-To: <424987@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#pullrequestreview-3016142059
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated this further and it appears that `opencode` does not support generating completions via the command `opencode completion {bash,fish,zsh}`. Instead, running this command displays the help message, indicating that the command does not exist. 

Building `opencode` with the previous changes applied confirms this, as shown by the following error:

```
> ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/g024g03qi8nk8si0bfd4ibfvf3mn664k-opencode-0.1.194/share/bash-completion/completions/opencode.bash' does not exist or has zero size
```

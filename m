From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Tue, 30 Sep 2025 20:41:08 +0000
Message-ID: <415487.c3353737280@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-3353737280
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would consider this a bug.

I also use zsh, and it has taken me probably a year and a half (including a [discourse post](https://discourse.nixos.org/t/cant-run-nix-shell-in-scripts-rm-not-found/46587) where nobody could help me) to figure out why I can't use nix-shell in scripts, and it's taken until (finally) now to find a real solution to this problem. I only discovered this issue through a google search after I decided to look into it again.

I have used [`chisui/zsh-nix-shell`](https://github.com/chisui/zsh-nix-shell) (a zsh plugin) to solve related issues when trying to use `nix-shell` in interactive zsh prompts. If it's possible to build compatibility layers (like this) to make nix-shell work with shells other than bash, would it be possible to make something that works for all shells?

I don't think it should be this easy to break nix-shell. If nothing can change and this is the only way to do this, we should at least add some error messages that indicate what is wrong. Anything would be better than an internal error about `rm` not existing.

Thanks @ncaq for posting this!


> PS: I should also note that my initial problem is slightly different than the one described in this issue. I am on NixOS and I have zsh set as my user shell. My problem was initially that I couldn't use `nix-shell` in shell scripts (through the nix-shell command, as well as the [nix-shell shebang](https://nixos.wiki/wiki/Nix-shell_shebang)), despite being able to use it outside of them just fine (this was because I had `chisui/zsh-nix-shell`, but I didn't make the connection at the time). Now that I know about the `NIX_BUILD_SHELL` environment variable, I can set it to `bash` before I run scripts that use a `nix-shell` shebang, or I can set it inside scripts that run a command or two through `nix-shell`.

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Wed, 19 Mar 2025 14:53:48 +0000
Message-ID: <388788.rc2003548283@nixpkgs.nixlore.dev>
In-Reply-To: <388788.rc1990374578@nixpkgs.nixlore.dev>
References: <388788@nixpkgs.nixlore.dev> <388788.rc1990374578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388788#discussion_r2003548283
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -239,9 +239,9 @@ rec {
> [...]
>        # completion (cli)
> -      installShellCompletion --bash ./contrib/completion/bash/docker
> -      installShellCompletion --fish ./contrib/completion/fish/docker.fish
> -      installShellCompletion --zsh  ./contrib/completion/zsh/_docker
> +      installShellCompletion --bash --name docker <($out/bin/docker completion bash)
> +      installShellCompletion --fish --name docker.fish <($out/bin/docker completion fish)
> +      installShellCompletion --zsh --name _docker <($out/bin/docker completion zsh)
>      '';

Ah, please apply it if you'd like. I don't think the protocol is clearly defined anywhere, but in my experience it's usually the PR author that applies suggestions, unless agreed upon otherwise (for most open source projects).

The checkbox that allows maintainers to push their own commits to the PR is usually checked on by default and can be quite invisible, so most people don't assume that the PR author has explicitly agreed to let maintainers push commits until they say so in a comment or something. I think it's nice this way, so we don't end up with cases of maintainers overrunning other contributors.

It's also possible to add "Co-authored-by: name <email>" to commits. But it's often left for small comments like this, where the main work was done by the PR author.

Also as a side note, if you choose to use GitHub's apply button, you should pull the branch afterwards and squash the changes into the commits they belong to (whether through interactive rebasing or some other technique). This is to keep a clean git history where each commit is a logical unit, which [is specified by a commit convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

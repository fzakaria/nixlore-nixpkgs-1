From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: recommend usage of `--use-remote-sudo` when switching configurations
Date: Mon, 16 Sep 2024 20:56:17 +0000
Message-ID: <342338.rc1761954547@nixpkgs.nixlore.dev>
In-Reply-To: <342338.rc1761583532@nixpkgs.nixlore.dev>
References: <342338@nixpkgs.nixlore.dev> <342338.rc1761583532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342338#discussion_r1761954547
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
> @@ -19,14 +20,16 @@ user services.
> [...]
>  
>  ::: {.warning}
> -These commands must be executed as root, so you should either run them
> -from a root shell or by prefixing them with `sudo -i`.
> +Applying a configuration must be executed by the root user, so you should run
> +commands that apply configurations (`switch`, `boot`) with the
> +`--use-remote-sudo` flag, or as the root user by prefixing the command with
> +`sudo -E`.

Here's my updated proposal:

```markdown
Applying a configuration is an action that must be done by the root user, so the
`switch`, `boot` and `test` commands should be ran with the `--use-remote-sudo`
flag. Despite its odd name, this flag runs the activation script with elevated
permissions, regardless of whether or not the target system is remote, without
affecting the other stages of the `nixos-rebuild` call. This allows unprivileged
users to rebuild the system and only elevate their permissions when necessary.

Alternatively, one can run the whole command as root while preserving user
environment variables by prefixing the command with `sudo -E`. However, this
method may create root-owned files in `$HOME/.cache` if Nix decides to use the
cache during evaluation.
```

A bit verbose, but should get the point across.

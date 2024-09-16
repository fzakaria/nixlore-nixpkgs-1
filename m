From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: recommend usage of `--use-remote-sudo` when switching configurations
Date: Mon, 16 Sep 2024 17:36:57 +0000
Message-ID: <342338.rc1761583532@nixpkgs.nixlore.dev>
In-Reply-To: <342338.patch.8bf0396bf6c6@nixpkgs.nixlore.dev>
References: <342338@nixpkgs.nixlore.dev> <342338.patch.8bf0396bf6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342338#discussion_r1761583532
X-GitHub-Login: cafkafk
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

this is just an example, feel free to write it in a better way
```suggestion
Applying a configuration must be executed by the root user, so you should run
commands that apply configurations (`switch`, `boot`) with the confusingly named
`--use-remote-sudo` flag, which runs the activation script with elevated permissions (regardless of whether or not it is remote).

Alternatively run the command as root while preserving user env vars by prefixing the command with `sudo -E`.
```

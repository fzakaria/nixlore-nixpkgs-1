From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:48:50 +0000
Message-ID: <317026.rc1866866376@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866866376
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> [...]
> +
> +    grub_boot: Grub,
> +    grub_store: Option<Grub>,
> +
> +    default_config: &'conf Path,
> +    pub copied: HashSet<PathBuf>,
> +
> +    dry_run: bool,

It seems error prone to have `!dry_run` every where. Could be nice to have a wrapper for each `fs` function we use that checks the flag automatically.
A TODO is fine by me if you like the idea:
```suggestion
    // TODO: create wrappers for fs functions we use that check `$DRY_RUN` automatically
    dry_run: bool,
```

From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove usage of sudo as root user
Date: Sun, 02 Feb 2025 19:40:43 +0000
Message-ID: <378837.rc1938562661@nixpkgs.nixlore.dev>
In-Reply-To: <378837.patch.db915e33829c@nixpkgs.nixlore.dev>
References: <378837@nixpkgs.nixlore.dev> <378837.patch.db915e33829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378837#discussion_r1938562661
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
> @@ -52,8 +52,8 @@ because the specified keys are restricted to running borg serve and can only
>  access this single repository. You need the output of the generate pub file.
>  
>  ```ShellSession
> -# sudo ssh-keygen -N '' -t ed25519 -f /run/keys/id_ed25519_my_borg_repo
> -# cat /run/keys/id_ed25519_my_borg_repo
> +$ sudo ssh-keygen -N '' -t ed25519 -f /run/keys/id_ed25519_my_borg_repo
> +$ cat /run/keys/id_ed25519_my_borg_repo

That doesn't even work. If you run ssh-keygen as root, it will create key with 0600 permissions, so you can't cat it as regular user.

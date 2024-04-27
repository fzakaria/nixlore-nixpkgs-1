From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add nixpkgs-merge-bot usage paragraph
Date: Sat, 27 Apr 2024 15:39:41 +0000
Message-ID: <305553.rc1581848803@nixpkgs.nixlore.dev>
In-Reply-To: <305553.patch.299c0dad477f@nixpkgs.nixlore.dev>
References: <305553@nixpkgs.nixlore.dev> <305553.patch.299c0dad477f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305553#discussion_r1581848803
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -333,6 +333,8 @@ Container system, boot system and library changes are some examples of the pull
>  The *Nixpkgs committers* are people who have been given
>  permission to merge.
>  
> +To streamline autoupdates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge` if the package resides in `pkgs/by-name` and the commenter is among the package maintainers. The bot ensures that all ofBorg checks, except for darwin, are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofBorg to finish before attempting the merge again.

Since there are discussions about the future roles of merge bot, I think it should be moire future-proof.

```suggestion
To streamline automated updates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge`. The bot will verify if the following conditions are met, refusing to merge otherwise:
- the commenter that issued the command should be among the package maintainers;
- the package should reside in `pkgs/by-name`.

Further, nixpkgs-merge-bot will ensure all ofBorg checks (except the Darwin-related ones) are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofBorg to finish before attempting the merge again.
```

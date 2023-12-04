From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Mon, 04 Dec 2023 16:43:56 +0000
Message-ID: <271067.rc1414188414@nixpkgs.nixlore.dev>
In-Reply-To: <271067.patch.e6b66f08a532@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev> <271067.patch.e6b66f08a532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#discussion_r1414188414
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -37,7 +37,7 @@ of actions is always the same:
>  - Forget about the failed state of units (`systemctl reset-failed`)
>  - Reload systemd (`systemctl daemon-reload`)
>  - Reload systemd user instances (`systemctl --user daemon-reload`)
> -- Set up tmpfiles (`systemd-tmpfiles --create`)
> +- Reactivate sysinit (systemctl restart sysinit-reactivation.target)

nit: (the rest of these parentheticals are backquoted, might as well stay consistent)

```suggestion
- Reactivate sysinit (`systemctl restart sysinit-reactivation.target`)
```

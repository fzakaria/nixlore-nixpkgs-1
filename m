From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 17:55:38 +0000
Message-ID: <385143.rc2027495170@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027495170
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +          }
> +          ```
> +
> +          Note that you should be careful about where you use the desync: by using it you no
> +          longer have a single nixpkgs evaluation, and mix-and-matching packages could lead
> +          to unexpected results.
> +          Most of the time, you should likely use one full container for each desync, this
> +          way each nixos evaluation will be with a consistent set of packages.

This feels like it'd benefit from being a `{.warning}` or `{.note}` admonition?

```md
::: {.warning}

TEXT

:::
```

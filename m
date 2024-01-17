From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Wed, 17 Jan 2024 22:03:11 +0000
Message-ID: <271067.rc1456539318@nixpkgs.nixlore.dev>
In-Reply-To: <271067.patch.8f3abd21aad7@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev> <271067.patch.8f3abd21aad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#discussion_r1456539318
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -51,6 +51,17 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> [...]
> +  allows to restart multiple services that are ordered before sysinit.target
> +  and respect the ordering between the services.
> +  `systemd-tmpfiles-setup.service` now sets `RefuseManualStop = false` so that
> +  the unit can be restarted by switch-to-configuration. When upgrading via a
> +  system switch, however, this will lead to a failure because on the previous
> +  generation it is still `RefuseManualStop = true`. See [this
> +  issue](https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1845714645)
> +  for context. A reboot will solve this issue.

This bit about `RefuseManualStop` is not actually true anymore in the current state of this PR.

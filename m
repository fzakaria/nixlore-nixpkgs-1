From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: add option to import extra pools during stage 1
Date: Sat, 27 Jul 2024 01:15:38 +0000
Message-ID: <330302.c2253691056@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302#issuecomment-2253691056
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the `boot.zfs.extraPools` option says it allows passing a GUID, but when I tried it made my boot hang. The `zpool list "$pool"` line in the [zpoolImported](https://github.com/NixOS/nixpkgs/blob/ea4c80b39be4c09702b0cb3b42eab59e2ba4f24b/nixos/modules/tasks/filesystems/zfs.nix#L78) function [does not accept GUIDs](https://openzfs.github.io/openzfs-docs/man/master/8/zpool-list.8.html). Passing a GUID _n_ will cause it to output every _n_ seconds, so it stalls.

Adding a GUID and running `nixos-rebuild switch` will hang forever on `restarting sysinit-reactivation.target`. Interrupting the process with `Ctrl+Z` leaves a dangling `nixos-rebuild-switch-to-configuration.service` running, which has to be killed in order to rebuild again.

On top of that - and I didn't test this thoroughly because it was a pain to fix, so I'm not 100% sure what caused this - after adding a GUID all my recent NixOS generations had broken stage 2s. They all had the GUID import added retroactively and would hang forever. I had to rebuild from a live USB to be able to boot again.

I wasn't sure if I should remove the mention of allowing GUID in the option(s), or if they needed to be fixed, so I left them as is for now.

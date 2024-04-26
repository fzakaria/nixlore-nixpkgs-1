From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 26 Apr 2024 14:55:33 +0000
Message-ID: <303286.c2079556617@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2079556617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be very disappointed if 24.05 didn't include systemd stage 1 by default, but I do have a lot of work left to make that happen. [This issue](https://github.com/NixOS/nixpkgs/issues/287308) looks worse than it is. Hopefully I can power this out in the next week or two. Any help would be appreciated. 

In srvos we still have a list of conditions when we need to disable systemd stage1: https://github.com/nix-community/srvos/blob/a1bbd4ab45c065bb2583f6344f9f72663c683fcb/nixos/common/default.nix#L20
I think those should be addressed before we can enable this. And than we should also have at least a decent amount of time to test this new implementation, which is currently only used by a subset of all NixOS users - Probably more time than compared to a systemd upgrade. It may also requires deprecation warnings for all options like `boot.initrd.postDeviceCommands` (if used by users)

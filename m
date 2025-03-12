From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.7.3 -> 0.8.2
Date: Wed, 12 Mar 2025 11:48:41 +0000
Message-ID: <388999.c2717612791@nixpkgs.nixlore.dev>
In-Reply-To: <388999@nixpkgs.nixlore.dev>
References: <388999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388999#issuecomment-2717612791
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll remove the passthru tests. Probably as part of this PR.

Due to https://github.com/Nexus-Mods/NexusMods.App/issues/2179, (+ [its duplicate](https://github.com/Nexus-Mods/NexusMods.App/issues/2369)), and also https://github.com/Nexus-Mods/NexusMods.App/issues/2840 it is not currently feasible to run any of the app's CLI commands within a sandboxed environment without network access.

I think this has gotten worse in recent versions, https://github.com/Nexus-Mods/NexusMods.App/issues/2840 may be new to v0.8 afaict.

Currently all these tests do is make the ofborg CI fail.

I appreciate the CLI is not the highest priority for a GUI app, and its model of having one main process and the CLI _either_ needing to start that process _or_ attach to it depending on a) what the command needs to do and b) whether a main process is already running is difficult to get right. But hopefully this will improve in future versions.

We can always add these tests back again once it is possible to run the CLI commands without network access.

It may also be possible to download a pinned version of whatever the app is attempting to download, and copy it into the app's cache before running the tests. But this seems unnecessarily complex.

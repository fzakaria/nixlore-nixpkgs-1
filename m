From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: Consolidate the wantedBy of user and system units behind a autoStart boolean option
Date: Mon, 04 Nov 2024 18:17:43 +0000
Message-ID: <353371.c2455400757@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371#issuecomment-2455400757
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I do think a proposal like that makes significantly more sense. Currently we just don't process `[Install]` sections from upstream `systemd.packages` units, and we implement `wantedBy` and friends for nixos-defined units manually. Putting the nixos options in the `[Install]` section and processing it correctly seems wise to me. And I like the idea of units having an `install` or `doInstall` boolean option to control whether this is done. This way the original intent of this PR can still be achieved.

For compatibility's sake, we'd want this to be true by default for nixos-defined units, and we'd want the `generateUnits` script to behave as though it's false for `systemd.packages` units, otherwise we'll get units newly pulled in that weren't before. Over time, we can gradually move away from replicating upstream `[Install]` sections by replacing our manual `wantedBy`s with `doInstall = true`, but I would strongly suggest against trying to automate this conversion tree-wide.

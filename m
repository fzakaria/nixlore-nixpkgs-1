From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etc-overlay: restore default permissions for the metadata mount
Date: Sun, 10 Aug 2025 14:02:37 +0000
Message-ID: <411060.r3103636775@nixpkgs.nixlore.dev>
In-Reply-To: <411060@nixpkgs.nixlore.dev>
References: <411060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411060#pullrequestreview-3103636775
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the `DefaultDependencies=false` is correct but the comment explaining its reasoning isn't. The reason the `DefaultDependencies=false` is correct is mostly not relevant in real world use cases, so I'm not surprised that running with that removed hasn't been an issue for you. But the main idea is that we want that as a dep of `initrd-fs.target`, not `local-fs.target`, which _is correct_, but the comment talking about `sshd` and `network.target` isn't because those don't depend on `local-fs.target` in initrd (although arguably `sshd` should, if only we killed the `sysinit -> cryptsetup` dep).

So I think we should leave the `DefaultDependencies=false`, but change the comment to something more like: "Mounts that aren't under `/sysroot` go in `local-fs.target` by default, but we want this in `initrd-fs.target`".

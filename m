From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{bcache,lvm}: enable when using systemd in stage 1 initrd
Date: Sun, 22 Sep 2024 17:02:23 +0000
Message-ID: <343760.c2366875162@nixpkgs.nixlore.dev>
In-Reply-To: <343760@nixpkgs.nixlore.dev>
References: <343760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343760#issuecomment-2366875162
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of a slightly bigger change I wanted to make this week. LVM, bcache (not fs), and swraid are all things that work by default in scripted initrd but not systemd initrd. As much as I would prefer for these things to be detected with `nixos-generate-config`, I think we should just enable them all by default in systemd initrd. We did already do the work to have swraid detected, including `stateVersion`-based compatibility logic for existing configs, but I think it would be better to just revert that and enable it by default.

It'd be nice to get it all done at once, if you feel comfortable adding those other two things to this PR. If not, I can do it in another PR.

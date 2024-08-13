From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 13 Aug 2024 00:12:49 +0000
Message-ID: <307528.r2234208928@nixpkgs.nixlore.dev>
In-Reply-To: <307528@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#pullrequestreview-2234208928
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall, this is great! I do think it could make sense to take some of this upstream. Something that would be fairly typical of systemd's code would be having `systemd-tmpfiles-setup` recognize when it's in initrd and automatically exclude `/sysroot`, unless `--prefix=/sysroot` was given (implying it's actually `systemd-tmpfiles-setup-sysroot.service`). But we don't have to upstream it for this PR.

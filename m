From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Thu, 23 Jan 2025 14:14:05 +0000
Message-ID: <357523.c2609916840@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#issuecomment-2609916840
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can, in fact, use `systemd-repart` for cloud images without rebooting in exactly the same way, though you have to combine it with `systemd-growfs` (which of course also works online). The only limitation here is that `systemd-repart` does not currently do MBR. Upstream is open to this being implemented, and I would rather see it implemented there than in our own bespoke implementation.

In fact, we do have an option `boot.growPartition` that is also extremely similar to this, which has languished as underfeatured and unmaintained, and the *only* reason we haven't removed it or reimplemented it with repart already is because `systemd-repart` doesn't support MBR yet. I do not want to see that expanded; I want to see `systemd-repart` support MBR.

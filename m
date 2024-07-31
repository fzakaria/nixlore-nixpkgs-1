From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't deploy nixos config due to systemd-boot
Date: Wed, 31 Jul 2024 01:42:12 +0000
Message-ID: <331170.c2259471605@nixpkgs.nixlore.dev>
In-Reply-To: <331170@nixpkgs.nixlore.dev>
References: <331170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331170#issuecomment-2259471605
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the issue appears to be that your `bootx64.efi` binary is using lower case. This isn't *supposed* to matter, since vfat is a case insensitive file system, but [this systemd issue](https://github.com/systemd/systemd/issues/33392) describes a regression caused by [this PR](https://github.com/systemd/systemd/pull/30418). A fix is waiting in https://github.com/systemd/systemd/pull/33400, which we decided to include in our 256 update in NixOS. But it appears to be incomplete. I think we should instead revert the original patch that caused the regression.

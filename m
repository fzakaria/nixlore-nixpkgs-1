From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Fri, 08 Mar 2024 04:20:13 +0000
Message-ID: <293586.c1985015396@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1985015396
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what's weird here is that the dependency on `/dev/gpt-auto-root` shouldn't be created by `systemd-gpt-auto-generator` if you don't have the `efivarfs` kernel module available in your initrd. Now, if you *do* have `efivarfs` in your initrd, then this is certainly a bug that I think I can explain; but I'm not sure why you would. We do have a pr (https://github.com/NixOS/nixpkgs/pull/282022) that ought to fix this though, since it configures `root=` on the cmdline so that `systemd-gpt-auto-generator` only does the right thing instead of just assuming it should run when it shouldn't. But again, this shouldn't be necessary because it's very unusual to have `efivarfs` in your initrd.

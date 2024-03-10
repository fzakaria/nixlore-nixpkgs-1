From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Sun, 10 Mar 2024 21:24:54 +0000
Message-ID: <293586.c1987367380@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1987367380
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this issue on a much simpler setup: aarch64 with a tmpfs `/` mount configured in `/etc/fstab` via `fileSystems`. It as fixed by explitily providing `root=fstab` on the kernel cmdline.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: allow /bin/sh in udev rules
Date: Thu, 14 Dec 2023 22:02:12 +0000
Message-ID: <274264.c1856745461@nixpkgs.nixlore.dev>
In-Reply-To: <274264@nixpkgs.nixlore.dev>
References: <274264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274264#issuecomment-1856745461
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to [581226c](https://github.com/NixOS/nixpkgs/commit/581226cfb456b4c116594f1b79f45945703a4a4c), the `/bin/sh -> ${bash}/bin/sh` change in bcache-tools was needed to fix `services.udev.packages = [ bcache-tools ]`. Is that not true anymore?

Yes, this was needed because the regex in the "udev checking phase" was too strict. One of the two commits in here is relaxing it to (also) allow (only) `/bin/sh`.

> I don't have bandwith to look into this right now. Although I look forward to a systemd initramfs, just be careful not to break the non-systemd initrd in the meantime :-)

We should have `/bin/sh` in the old initrd too, and the test I ran with the non-systemd initrd.

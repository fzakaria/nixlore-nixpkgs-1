From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-in-initrd: systemd-makefs only added if autoFormat = yes
Date: Mon, 18 Dec 2023 20:14:56 +0000
Message-ID: <274310.c1861526764@nixpkgs.nixlore.dev>
In-Reply-To: <274310@nixpkgs.nixlore.dev>
References: <274310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274310#issuecomment-1861526764
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli This is intentional: #234877
> 
> systemd-growfs is an online operation. We do it during stage 2 when `autoResize` is enabled.

Makes sense, and I even reviewed this PR :laughing: sorry.

> oh, but I see, you're saying we should add `makefs` in case users add the fstab option themselves and don't use the `autoFormat` NixOS option. I think that makes sense. The point of the previous comment stands though; growfs is intentionally not in stage 1.

Yes, in case the fstab options contain `x-systemd.makefs` we should also `needMakefs` (or just add it unconditionally)

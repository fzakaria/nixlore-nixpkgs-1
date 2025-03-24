From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: file content missing in generated erofs when using overlay
Date: Mon, 24 Mar 2025 14:39:40 +0000
Message-ID: <392109.c2748364091@nixpkgs.nixlore.dev>
In-Reply-To: <392109@nixpkgs.nixlore.dev>
References: <392109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392109#issuecomment-2748364091
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a search on the etc-dump file and found that the sudoers is the only "file", all other things are symlinks. I don't know why.

But I think here's the direct cause:
In [this line](https://github.com/NixOS/nixpkgs/blob/1b288bca003d5c9edc851bbf268c43591cea3aac/nixos/modules/system/etc/build-composefs-dump.py#L202), the payload is set to target, instead of source.

And the sudoers file, the only `file` in `/etc`, becomes the victim.

---

edit: I misunderstood how composefs works. It only stores metadata. So previous lines are wrong, and I need to find now the backing dir for overlay etc works now...
Sorry for my stupid…

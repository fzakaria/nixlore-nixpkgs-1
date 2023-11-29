From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Wed, 29 Nov 2023 18:56:53 +0000
Message-ID: <270611.c1832516858@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#issuecomment-1832516858
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that you're using `depends` wrong. It should be a list of stage 2 paths. NixOS is supposed to take care of prepending the stage 1 `/sysroot` / `/mnt-root` for you. This is for `depends` though, not the overlay mount options. What you've done will necessarily depend on `/sysroot/sysroot/foo` instead, once `depends` is implemented for systemd; which, I might add, it is not, so this misuse of `depends` isn't even doing anything.

From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Fri, 01 Dec 2023 18:26:03 +0000
Message-ID: <270611.c1836581559@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#issuecomment-1836581559
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The point is that you're using `depends` wrong. It should be a list of stage 2 paths. NixOS is supposed to take care of prepending the stage 1 `/sysroot` / `/mnt-root` for you. This is for `depends` though, not the overlay mount options. What you've done will necessarily depend on `/sysroot/sysroot/foo` instead, once `depends` is implemented for systemd; which, I might add, it is not, so this misuse of `depends` isn't even doing anything.

@ElvishJerricco Right, `depends` doesn't need to be changed. I dropped that.

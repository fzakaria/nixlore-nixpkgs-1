From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build on riscv64 and ppc64
Date: Sun, 10 Mar 2024 08:44:47 +0000
Message-ID: <294508.c1987146385@nixpkgs.nixlore.dev>
In-Reply-To: <294508@nixpkgs.nixlore.dev>
References: <294508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294508#issuecomment-1987146385
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, patches are also supposed to be applied unconditionally, and have possible switching logic done inside the patched source itself, to make sure future version bumps dont silently not apply on other arches.

The musl stuff is an exception, as we know that patchset is usually lagging a bit behind and we were ok with it not working all the time. The glibc specific patch also should be made conditional - I'll follow up on that.

Regarding your commit, I tried to follow the breadcrumbs, and saw it might be backported. If this is already backported in systemd-stable, I'd be ok with introducing the patch conditionally in nixpkgs now, but adding a comment to drop it once bumping past vXXX.X - otherwise it will get forgotten.

If it's not in systemd-stable yet, let's add it unconditional and go through the regular staging process.

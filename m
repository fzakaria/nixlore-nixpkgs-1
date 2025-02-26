From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Wed, 26 Feb 2025 21:13:39 +0000
Message-ID: <375062.c2686211004@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2686211004
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely think a tmpfiles rule to symlink anything into `/usr` is the wrong choice. @eliasp's approach seems pretty reasonable to me. And it wouldn't be the first time we hard coded `/run/current-system` into something like systemd. We do that for `SYSTEMD_BINARY_PATH`, and we patch `/run/booted-system` and `/run/current-system` into the `modprobe` we use too.

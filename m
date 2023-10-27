From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] initrd/zfs: import from /dev/disk/by-uuid/
Date: Fri, 27 Oct 2023 15:55:20 +0000
Message-ID: <263662.c1783149349@nixpkgs.nixlore.dev>
In-Reply-To: <263662@nixpkgs.nixlore.dev>
References: <263662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263662#issuecomment-1783149349
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that in most circumstances, `by-id` is preferred, because that means `zpool status` will display device names that have something like the serial number in them, which helps with identifying which device is which physically.

Allowing `devNodes` to be a list is an interesting idea. The `zpool import` command seems to be able to accept multiple `-d` arguments in one invocation, so that would work quite nicely.

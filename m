From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: update homepage
Date: Tue, 02 Apr 2024 22:55:05 +0000
Message-ID: <301063.rc1548719397@nixpkgs.nixlore.dev>
In-Reply-To: <301063.rc1548707754@nixpkgs.nixlore.dev>
References: <301063@nixpkgs.nixlore.dev> <301063.rc1548707754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301063#discussion_r1548719397
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1112,6 +1112,7 @@ in {
>            "ls -l /dev/vda* >&2",
>            "cat /proc/partitions >&2",
>            "udevadm control --stop-exec-queue",
> +          "mkdir -p /run/mdadm", # TODO why is this needed? regression in mdadm 4.3?

In 4.2 failure to create was ignored as best I can tell ([src](https://git.kernel.org/pub/scm/utils/mdadm/mdadm.git/tree/lib.c?h=mdadm-4.2&id=e30ca260741d727e6f444e8f2ce25fe7a5a26567#n182)).

We set `RUN_DIR` in our packaging to `/run/.mdadm`, and upstream Makefile `MAP_DIR=$(RUN_DIR)`.

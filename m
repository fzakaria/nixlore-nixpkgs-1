From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: update homepage
Date: Tue, 02 Apr 2024 22:40:52 +0000
Message-ID: <301063.rc1548707754@nixpkgs.nixlore.dev>
In-Reply-To: <301063.r1975193618@nixpkgs.nixlore.dev>
References: <301063@nixpkgs.nixlore.dev> <301063.r1975193618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301063#discussion_r1548707754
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

I think I’ve found the bug. Going to test a patch. They are incorrectly [hardcoding the path](https://git.kernel.org/pub/scm/utils/mdadm/mdadm.git/tree/udev.c?id=9f376da6439b07dc93ae084ab576e133b9d8d839#n170).

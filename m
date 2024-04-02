From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdadm: Fix hardcoded directory
Date: Tue, 02 Apr 2024 23:11:49 +0000
Message-ID: <301081.rc1548728756@nixpkgs.nixlore.dev>
In-Reply-To: <301081.patch.49e6c686f870@nixpkgs.nixlore.dev>
References: <301081@nixpkgs.nixlore.dev> <301081.patch.49e6c686f870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301081#discussion_r1548728756
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/fix-hardcoded-mapdir.patch b/pkgs/os-specific/linux/mdadm/fix-hardcoded-mapdir.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/udev.c
> ++++ b/udev.c
> +@@ -167,7 +167,7 @@ enum udev_status udev_block(char *devnm)
> + 	int fd;
> + 	char *path = xcalloc(1, BUFSIZ);
> + 
> +-	snprintf(path, BUFSIZ, "/run/mdadm/creating-%s", devnm);
> ++	snprintf(path, BUFSIZ, "%s/creating-%s", MAP_DIR, devnm);

Please scrutinize my C for sanity, I’m rusty.

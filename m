From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: include binaries from driver package
Date: Wed, 15 Jan 2025 13:24:23 +0000
Message-ID: <372320.rc1916646047@nixpkgs.nixlore.dev>
In-Reply-To: <372320.rc1916641734@nixpkgs.nixlore.dev>
References: <372320@nixpkgs.nixlore.dev> <372320.rc1916641734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372320#discussion_r1916646047
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/0002-nvc-nvidia-docker-compatible-binary-lookups.patch b/pkgs/by-name/li/libnvidia-container/0002-nvc-nvidia-docker-compatible-binary-lookups.patch
> @@ -3,42 +3,26 @@ From: Moritz Sanft <58110325+msanft@users.noreply.github.com>
> [...]
>           char path[PATH_MAX];
>           int rv = -1;
> 
>  -        if ((env = secure_getenv("PATH")) == NULL) {
> -+        if ((os_path = secure_getenv("PATH")) == NULL) {
> ++        // TODO: Remove this patch once `virtualisation.docker.enableNvidia` is removed from NixOS.
> ++        // It only exists to maintain compatibility with the old nvidia-docker package.
> ++        if ((env = "/run/nvidia-docker/bin:/run/nvidia-docker/extras/bin:@driverLink@/bin") == NULL) {

If I'm not mistaken, `/run/nvidia-docker/bin` are remnants of `virtualisation.docker.enableNvidia`. This patch goes back to always using that, while adding `@driverLink@/bin`. I had added additional support for `PATH` before (#366855), but things went south there as I introduced a bug. Looking back at that, I decided to go back to a static path, which I did in this PR.

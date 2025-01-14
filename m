From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: include binaries from driver package
Date: Tue, 14 Jan 2025 16:57:53 +0000
Message-ID: <372320.rc1915256884@nixpkgs.nixlore.dev>
In-Reply-To: <372320.patch.6e4ca5ceaa4c@nixpkgs.nixlore.dev>
References: <372320@nixpkgs.nixlore.dev> <372320.patch.6e4ca5ceaa4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372320#discussion_r1915256884
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/0002-nvc-nvidia-docker-compatible-binary-lookups.patch b/pkgs/by-name/li/libnvidia-container/0002-nvc-nvidia-docker-compatible-binary-lookups.patch
> @@ -3,42 +3,26 @@ From: Moritz Sanft <58110325+msanft@users.noreply.github.com>
> [...]
>  -        if ((env = secure_getenv("PATH")) == NULL) {
> -+        if ((os_path = secure_getenv("PATH")) == NULL) {
> ++        // TODO: Remove this patch once `virtualisation.docker.enableNvidia` is removed from NixOS.
> ++        // It only exists to maintain compatibility with the old nvidia-docker package.
> ++        if ((env = "/run/nvidia-docker/bin:/run/nvidia-docker/extras/bin:@driverLink@/bin") == NULL) {
>                   error_setx(err, "environment variable PATH not found");
>                   return (-1);
>           }

Unless you wanted to keep the `if` statement for some reason, I'm okay with this being removed entirely.

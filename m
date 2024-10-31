From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix Linux build on staging-next
Date: Thu, 31 Oct 2024 00:51:41 +0000
Message-ID: <352507.rc1823640469@nixpkgs.nixlore.dev>
In-Reply-To: <352507.rc1823638759@nixpkgs.nixlore.dev>
References: <352507@nixpkgs.nixlore.dev> <352507.rc1823638759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352507#discussion_r1823640469
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/patches/0020-Fall-back-to-readlink-on-Linux.patch b/pkgs/by-name/xa/xar/patches/0020-Fall-back-to-readlink-on-Linux.patch
> @@ -0,0 +1,43 @@
> [...]
> ++#if defined(__APPLE__)
> + 	if (fcntl(fd, F_GETPATH, path_buff) < 0) {
> + 		close(fd);
> + 		return NULL;
> + 	}
> ++#elif defined(__linux__)
> ++	// Linux has to get the path to the file via `/proc`.
> ++	if (readlink("/proc/self/fd/<n>", &path_buff, PATH_MAX) < 0) {

No, it’s not. It was a placeholder I forgot to convert because I didn’t have much time tonight to work on stuff. I’ve marked this draft until I can get a chance to fix it tomorrow.
